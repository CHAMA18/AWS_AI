#!/usr/bin/env node

const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

function getEnv(name, fallback = '') {
  const value = process.env[name];
  return typeof value === 'string' ? value.trim() : fallback;
}

function requireEnv(name) {
  const value = getEnv(name);
  if (!value) {
    throw new Error(`Missing required environment variable: ${name}`);
  }
  return value;
}

function base64Url(input) {
  return Buffer.from(input)
      .toString('base64')
      .replace(/\+/g, '-')
      .replace(/\//g, '_')
      .replace(/=+$/g, '');
}

function parseServiceAccount() {
  const inlineJson = getEnv('GOOGLE_SERVICE_ACCOUNT_JSON');
  const jsonPath = getEnv('GOOGLE_SERVICE_ACCOUNT_PATH');

  if (!inlineJson && !jsonPath) {
    throw new Error(
      'Provide GOOGLE_SERVICE_ACCOUNT_JSON or GOOGLE_SERVICE_ACCOUNT_PATH.',
    );
  }

  const raw = inlineJson || fs.readFileSync(path.resolve(jsonPath), 'utf8');
  const parsed = JSON.parse(raw);

  if (!parsed.client_email || !parsed.private_key) {
    throw new Error(
      'The service account JSON must contain client_email and private_key.',
    );
  }

  return parsed;
}

async function createAccessToken(serviceAccount) {
  const now = Math.floor(Date.now() / 1000);
  const header = {
    alg: 'RS256',
    typ: 'JWT',
  };
  const claimSet = {
    iss: serviceAccount.client_email,
    scope: 'https://www.googleapis.com/auth/cloud-platform',
    aud: 'https://oauth2.googleapis.com/token',
    exp: now + 3600,
    iat: now,
  };

  const signingInput = `${base64Url(JSON.stringify(header))}.${base64Url(JSON.stringify(claimSet))}`;
  const signer = crypto.createSign('RSA-SHA256');
  signer.update(signingInput);
  signer.end();

  const signature = signer.sign(serviceAccount.private_key);
  const assertion = `${signingInput}.${base64Url(signature)}`;

  const response = await fetch('https://oauth2.googleapis.com/token', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/x-www-form-urlencoded',
    },
    body: new URLSearchParams({
      grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
      assertion,
    }),
  });

  const payload = await response.json();
  if (!response.ok) {
    throw new Error(
      `Failed to create access token: ${response.status} ${JSON.stringify(payload)}`,
    );
  }

  if (!payload.access_token) {
    throw new Error('OAuth token response did not include access_token.');
  }

  return payload.access_token;
}

function sanitizeObjectName(name) {
  return name.replace(/^\/+/, '');
}

async function uploadToGcs(accessToken, bucket, objectName, localFilePath) {
  const fileBuffer = fs.readFileSync(localFilePath);
  const uploadUrl =
    `https://storage.googleapis.com/upload/storage/v1/b/${encodeURIComponent(bucket)}/o` +
    `?uploadType=media&name=${encodeURIComponent(objectName)}`;

  const response = await fetch(uploadUrl, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${accessToken}`,
      'Content-Type': 'application/jsonl',
      'Content-Length': String(fileBuffer.length),
    },
    body: fileBuffer,
  });

  const payload = await response.json();
  if (!response.ok) {
    throw new Error(
      `Failed to upload dataset to GCS: ${response.status} ${JSON.stringify(payload)}`,
    );
  }

  return `gs://${bucket}/${objectName}`;
}

function buildTuningRequest(trainingDatasetUri) {
  const baseModel = getEnv('VERTEX_BASE_MODEL', 'gemini-2.5-flash');
  const tunedModelDisplayName = getEnv(
    'VERTEX_TUNED_MODEL_DISPLAY_NAME',
    `presencekeeper-${Date.now()}`,
  );
  const validationDatasetUri = getEnv('VERTEX_VALIDATION_DATASET_URI');
  const epochCount = getEnv('VERTEX_EPOCH_COUNT');
  const learningRateMultiplier = getEnv('VERTEX_LEARNING_RATE_MULTIPLIER');
  const adapterSize = getEnv('VERTEX_ADAPTER_SIZE');

  const requestBody = {
    baseModel,
    supervisedTuningSpec: {
      trainingDatasetUri,
    },
    tunedModelDisplayName,
  };

  if (validationDatasetUri) {
    requestBody.supervisedTuningSpec.validationDatasetUri =
      validationDatasetUri;
  }

  const hyperParameters = {};
  if (epochCount) {
    hyperParameters.epochCount = Number(epochCount);
  }
  if (learningRateMultiplier) {
    hyperParameters.learningRateMultiplier = Number(learningRateMultiplier);
  }
  if (adapterSize) {
    hyperParameters.adapterSize = adapterSize;
  }
  if (Object.keys(hyperParameters).length > 0) {
    requestBody.supervisedTuningSpec.hyperParameters = hyperParameters;
  }

  return requestBody;
}

async function createTuningJob(accessToken, requestBody) {
  const projectId = requireEnv('GOOGLE_CLOUD_PROJECT');
  const location = getEnv('VERTEX_LOCATION', 'global');
  const endpoint =
    `https://${location}-aiplatform.googleapis.com/v1/projects/${projectId}/locations/${location}/tuningJobs`;

  const response = await fetch(endpoint, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${accessToken}`,
      'Content-Type': 'application/json; charset=utf-8',
    },
    body: JSON.stringify(requestBody),
  });

  const payload = await response.json();
  if (!response.ok) {
    throw new Error(
      `Failed to create Vertex tuning job: ${response.status} ${JSON.stringify(payload)}`,
    );
  }

  return payload;
}

async function main() {
  const serviceAccount = parseServiceAccount();
  const accessToken = await createAccessToken(serviceAccount);

  const localDatasetPath = path.resolve(
    getEnv(
      'LOCAL_TRAINING_DATASET',
      'training_data/presencekeeper_agent_finetune.jsonl',
    ),
  );
  if (!fs.existsSync(localDatasetPath)) {
    throw new Error(`Local dataset not found: ${localDatasetPath}`);
  }

  let trainingDatasetUri = getEnv('VERTEX_TRAINING_DATASET_URI');
  if (!trainingDatasetUri) {
    const bucket = requireEnv('GCS_BUCKET');
    const objectName = sanitizeObjectName(
      getEnv(
        'GCS_OBJECT_NAME',
        `presencekeeper/training/presencekeeper_agent_finetune_${Date.now()}.jsonl`,
      ),
    );
    trainingDatasetUri = await uploadToGcs(
      accessToken,
      bucket,
      objectName,
      localDatasetPath,
    );
    console.log(`Uploaded dataset: ${trainingDatasetUri}`);
  } else {
    console.log(`Using existing training dataset: ${trainingDatasetUri}`);
  }

  const requestBody = buildTuningRequest(trainingDatasetUri);
  console.log('Submitting Vertex tuning job...');
  const tuningJob = await createTuningJob(accessToken, requestBody);
  console.log(JSON.stringify(tuningJob, null, 2));
}

main().catch((error) => {
  console.error(error.message || error);
  process.exit(1);
});

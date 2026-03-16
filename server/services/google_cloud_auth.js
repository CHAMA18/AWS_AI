import fs from 'fs';
import path from 'path';
import crypto from 'crypto';

const CLOUD_PLATFORM_SCOPE = 'https://www.googleapis.com/auth/cloud-platform';
let cachedToken = null;

function getEnv(name, fallback = '') {
  const value = process.env[name];
  return typeof value === 'string' ? value.trim() : fallback;
}

function base64Url(input) {
  return Buffer.from(input)
    .toString('base64')
    .replace(/\+/g, '-')
    .replace(/\//g, '_')
    .replace(/=+$/g, '');
}

function readServiceAccount() {
  const inlineJson = getEnv('GOOGLE_SERVICE_ACCOUNT_JSON');
  const jsonPath = getEnv('GOOGLE_SERVICE_ACCOUNT_PATH');

  if (!inlineJson && !jsonPath) {
    return null;
  }

  const raw = inlineJson || fs.readFileSync(path.resolve(jsonPath), 'utf8');
  const parsed = JSON.parse(raw);

  if (!parsed.client_email || !parsed.private_key) {
    throw new Error(
      'The Google service account JSON must include client_email and private_key.',
    );
  }

  return parsed;
}

export function isGoogleCloudConfigured() {
  try {
    return Boolean(readServiceAccount());
  } catch {
    return false;
  }
}

export function getGoogleCloudProjectId() {
  const explicitProject =
    getEnv('GOOGLE_CLOUD_PROJECT') ||
    getEnv('GCLOUD_PROJECT') ||
    getEnv('GCP_PROJECT');

  if (explicitProject) {
    return explicitProject;
  }

  const serviceAccount = readServiceAccount();
  return serviceAccount?.project_id || null;
}

export function getGoogleCloudLocation() {
  return getEnv('VERTEX_LOCATION', 'us-central1');
}

export async function getGoogleCloudAccessToken(scopes = [CLOUD_PLATFORM_SCOPE]) {
  const serviceAccount = readServiceAccount();
  if (!serviceAccount) {
    throw new Error(
      'Google Cloud is not configured. Provide GOOGLE_SERVICE_ACCOUNT_JSON or GOOGLE_SERVICE_ACCOUNT_PATH.',
    );
  }

  const scopeKey = scopes.sort().join(' ');
  const now = Math.floor(Date.now() / 1000);

  if (
    cachedToken &&
    cachedToken.scopeKey === scopeKey &&
    cachedToken.expiresAt > now + 60
  ) {
    return cachedToken.accessToken;
  }

  const header = {
    alg: 'RS256',
    typ: 'JWT',
  };
  const claimSet = {
    iss: serviceAccount.client_email,
    scope: scopeKey,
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
  if (!response.ok || !payload.access_token) {
    throw new Error(
      `Failed to obtain Google Cloud access token: ${response.status} ${JSON.stringify(payload)}`,
    );
  }

  cachedToken = {
    scopeKey,
    accessToken: payload.access_token,
    expiresAt: now + Number(payload.expires_in || 3600),
  };

  return payload.access_token;
}

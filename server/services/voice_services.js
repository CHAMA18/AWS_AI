import {
  getGoogleCloudAccessToken,
  getGoogleCloudLocation,
  getGoogleCloudProjectId,
} from './google_cloud_auth.js';

function getEnv(name, fallback = '') {
  const value = process.env[name];
  return typeof value === 'string' ? value.trim() : fallback;
}

function getPreferredVoiceConfig() {
  return {
    languageCode: getEnv('PREFERRED_TTS_LANGUAGE_CODE', 'en-ZA'),
    voiceName: getEnv('PREFERRED_JOURNEY_VOICE', 'en-ZA-Standard-A'),
    speakingRate: Number.parseFloat(getEnv('PREFERRED_TTS_SPEAKING_RATE', '0.88')),
    pitch: Number.parseFloat(getEnv('PREFERRED_TTS_PITCH', '-0.5')),
  };
}

export async function transcribeAudio({
  audioBase64,
  mimeType = 'audio/webm',
  sampleRateHertz = 16000,
  languageCode = 'en-US',
  enableWordTimeOffsets = false,
}) {
  const accessToken = await getGoogleCloudAccessToken();
  const response = await fetch('https://speech.googleapis.com/v1/speech:recognize', {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${accessToken}`,
      'Content-Type': 'application/json; charset=utf-8',
    },
    body: JSON.stringify({
      config: {
        languageCode,
        model: 'latest_long',
        encoding: mimeType.includes('wav') ? 'LINEAR16' : 'WEBM_OPUS',
        sampleRateHertz,
        enableAutomaticPunctuation: true,
        enableWordTimeOffsets,
      },
      audio: {
        content: audioBase64,
      },
    }),
  });

  const payload = await response.json();
  if (!response.ok) {
    throw new Error(
      `Speech-to-Text request failed: ${response.status} ${JSON.stringify(payload)}`,
    );
  }

  const transcript = (payload.results || [])
    .flatMap((result) => result.alternatives || [])
    .map((alternative) => alternative.transcript || '')
    .join(' ')
    .trim();

  return {
    transcript,
    raw: payload,
  };
}

export async function synthesizeSpeech({
  text,
  ssml,
  languageCode,
  voiceName,
  audioEncoding = 'MP3',
  speakingRate,
  pitch,
}) {
  const preferredVoice = getPreferredVoiceConfig();
  const accessToken = await getGoogleCloudAccessToken();
  const response = await fetch('https://texttospeech.googleapis.com/v1/text:synthesize', {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${accessToken}`,
      'Content-Type': 'application/json; charset=utf-8',
    },
    body: JSON.stringify({
      input: ssml ? { ssml } : { text },
      voice: {
        languageCode: languageCode || preferredVoice.languageCode,
        name: voiceName || preferredVoice.voiceName,
      },
      audioConfig: {
        audioEncoding,
        speakingRate: speakingRate ?? preferredVoice.speakingRate,
        pitch: pitch ?? preferredVoice.pitch,
      },
    }),
  });

  const payload = await response.json();
  if (!response.ok) {
    throw new Error(
      `Text-to-Speech request failed: ${response.status} ${JSON.stringify(payload)}`,
    );
  }

  return {
    audioContent: payload.audioContent,
    audioEncoding,
    voiceName,
  };
}

export function buildVoiceReadiness() {
  return {
    projectId: getGoogleCloudProjectId(),
    location: getGoogleCloudLocation(),
    preferredJourneyVoice: getEnv('PREFERRED_JOURNEY_VOICE', 'en-ZA-Standard-A'),
    preferredTtsLanguageCode: getEnv('PREFERRED_TTS_LANGUAGE_CODE', 'en-ZA'),
  };
}

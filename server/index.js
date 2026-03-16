import 'dotenv/config';
import cors from 'cors';
import express from 'express';

import { createMemoryStore } from './services/firestore_memory_store.js';
import {
  executeToolCall,
  presenceKeeperToolDeclarations,
} from './services/presencekeeper_tools.js';
import {
  buildVoiceReadiness,
  synthesizeSpeech,
  transcribeAudio,
} from './services/voice_services.js';
import {
  generatePresenceKeeperReply,
  isVertexAiConfigured,
} from './services/vertex_ai.js';
import demoFlow from './config/hackathon_demo_flow.json' with { type: 'json' };

const app = express();
const port = process.env.PORT || 8080;
const geminiApiKey = process.env.GEMINI_API_KEY;
const geminiModel = process.env.GEMINI_MODEL || 'gemini-2.0-flash';
const allowedOrigin = process.env.ALLOWED_ORIGIN || '*';
const memoryStore = createMemoryStore();
const demoModeEnabled = ['1', 'true', 'yes', 'on'].includes(
  (process.env.DEMO_MODE || '').trim().toLowerCase(),
);

if (!isVertexAiConfigured() && !geminiApiKey) {
  console.error(
    'Missing Google Cloud service account config and GEMINI_API_KEY. Configure Vertex AI or the legacy Gemini proxy.',
  );
  process.exit(1);
}

app.use(
  cors({
    origin: allowedOrigin === '*' ? true : allowedOrigin,
  }),
);
app.use(express.json({ limit: '15mb' }));

function buildLegacyFallbackReply(conversation, residentName) {
  const lastUserTurn = [...conversation]
    .reverse()
    .find((turn) => turn?.speaker === 'user' && typeof turn?.text === 'string');
  const input = (lastUserTurn?.text || '').trim().toLowerCase();

  if (input.includes('pain') || input.includes('hurt') || input.includes('sore')) {
    return {
      reply: `I’m hearing discomfort, ${residentName}. Is it sharp, dull, or easing now?`,
      options: ['Sharp pain', 'Dull ache', 'Getting better'],
      status: 'Pain follow-up',
      ssml: `<speak>I’m hearing discomfort, ${residentName}. <break time="700ms"/> Is it sharp, dull, or easing now?</speak>`,
    };
  }

  if (input.includes('family') || input.includes('daughter') || input.includes('son')) {
    return {
      reply: `I can help with family connection. Would you like an update, a message, or a shared memory?`,
      options: ['Family update', 'Send message', 'Shared memory'],
      status: 'Family ready',
      ssml: '<speak>I can help with family connection. <break time="700ms"/> Would you like an update, a message, or a shared memory?</speak>',
    };
  }

  return {
    reply: `I’m Leo, and I’m with you, ${residentName}. What feels most important right now?`,
    options: ['How I feel', 'Today’s plan', 'Need support'],
    status: 'Leo listening',
    ssml: `<speak>I’m Leo, and I’m with you, ${residentName}. <break time="700ms"/> What feels most important right now?</speak>`,
  };
}

function normalizeLegacyGeminiPayload(payload, conversation, residentName) {
  const text =
    payload?.candidates?.[0]?.content?.parts?.[0]?.text ??
    payload?.text ??
    '';

  if (!text) {
    return buildLegacyFallbackReply(conversation, residentName);
  }

  try {
    const parsed = JSON.parse(text);
    const reply = typeof parsed.reply === 'string' ? parsed.reply.trim() : '';
    const options = Array.isArray(parsed.options)
      ? parsed.options.filter((item) => typeof item === 'string').slice(0, 3)
      : [];
    const status = typeof parsed.status === 'string' ? parsed.status.trim() : '';
    const ssml = typeof parsed.ssml === 'string' ? parsed.ssml.trim() : '';

    if (!reply || options.length < 3) {
      return buildLegacyFallbackReply(conversation, residentName);
    }

    return {
      reply,
      options,
      status: status || 'Response ready',
      ssml: ssml || `<speak>${reply}</speak>`,
    };
  } catch {
    return buildLegacyFallbackReply(conversation, residentName);
  }
}

function normalizeInput(value) {
  return typeof value === 'string'
    ? value.trim().toLowerCase().replace(/[^\w\s]/g, '')
    : '';
}

function buildDemoReply({ conversation, currentScreen, source, demoScenario }) {
  const lastUserTurn = [...conversation]
    .reverse()
    .find((turn) => turn?.speaker === 'user' && typeof turn?.text === 'string');
  const normalizedInput = normalizeInput(lastUserTurn?.text || '');
  const isFamilyScenario =
    demoScenario === 'hackathon_family' ||
    currentScreen === 'family_home_dashboard' ||
    currentScreen === 'family_gemini';

  if (!isFamilyScenario) {
    return null;
  }

  for (const step of demoFlow.steps) {
    for (const matcher of step.match) {
      if (normalizedInput.includes(normalizeInput(matcher))) {
        return {
          reply: step.reply,
          options: step.options,
          status: step.status,
          ssml: step.ssml,
          demo: true,
          scenario: demoFlow.name,
          step: step.id,
          source: source || 'demo',
        };
      }
    }
  }

  return {
    ...demoFlow.fallback,
    demo: true,
    scenario: demoFlow.name,
    step: 'fallback',
    source: source || 'demo',
  };
}

async function generateLegacyGeminiReply({
  conversation,
  profile,
  source,
  currentScreen,
}) {
  const recentTurns = conversation
    .slice(-8)
    .map((turn) => `${turn.speaker}: ${turn.text}`)
    .join('\n');

  const residentName = profile?.name || 'the resident';
  const careNotes = Array.isArray(profile?.care_notes)
    ? profile.care_notes.join('; ')
    : 'No additional care notes provided.';

  const prompt = `
You are Leo, an elite voice-first care companion.
You speak with warmth, emotional intelligence, precision, and calm confidence.
Your replies should feel natural and high-trust when spoken aloud.
The user may interrupt at any time, so every response must stand on its own.
Never sound robotic, never sound like a generic assistant, and avoid filler.

Resident name: ${residentName}
Current screen: ${currentScreen || 'home'}
Input source: ${source || 'unknown'}
Care notes: ${careNotes}

Recent conversation:
${recentTurns}

Return JSON only in this exact shape:
{
  "reply": "one short human-sounding spoken reply",
  "options": ["short option 1", "short option 2", "short option 3"],
  "status": "one very short live status string",
  "ssml": "<speak>optional spoken version</speak>"
}

Constraints:
- reply must be under 24 words
- each option must be under 5 words
- keep the tone supportive, attentive, and natural
- optimize the reply for spoken delivery
- vary your phrasing naturally across turns and do not repeat stock openings
- if this is the first interaction, introduce yourself as Leo naturally in the reply
`;

  const geminiResponse = await fetch(
    `https://generativelanguage.googleapis.com/v1beta/models/${geminiModel}:generateContent`,
    {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'X-goog-api-key': geminiApiKey,
      },
      body: JSON.stringify({
        contents: [
          {
            role: 'user',
            parts: [{ text: prompt }],
          },
        ],
        generationConfig: {
          responseMimeType: 'application/json',
        },
      }),
    },
  );

  const payload = await geminiResponse.json();
  if (!geminiResponse.ok) {
    throw new Error(
      `Legacy Gemini agent request failed: ${geminiResponse.status} ${JSON.stringify(payload)}`,
    );
  }

  return normalizeLegacyGeminiPayload(payload, conversation, residentName);
}

app.get('/health', (_request, response) => {
  response.json({
    ok: true,
    provider: isVertexAiConfigured() ? 'vertex-ai' : 'legacy-gemini',
    model: isVertexAiConfigured()
      ? process.env.VERTEX_MODEL || 'gemini-2.5-flash'
      : geminiModel,
    voice: buildVoiceReadiness(),
  });
});

app.post('/api/agent/respond', async (request, response) => {
  const {
    conversation,
    profile,
    source,
    current_screen: currentScreen,
    resident_id: residentId,
    audio_input: audioInput,
    demo_mode: demoMode,
    demo_scenario: demoScenario,
  } = request.body ?? {};

  if (!Array.isArray(conversation) || conversation.length === 0) {
    response.status(400).json({
      error: 'Request body must include a non-empty conversation array.',
    });
    return;
  }

  const resolvedResidentId =
    residentId ||
    profile?.resident_id ||
    profile?.id ||
    profile?.name?.toLowerCase().replace(/\s+/g, '-') ||
    'default-resident';

  try {
    const scriptedDemoReply = buildDemoReply({
      conversation,
      currentScreen,
      source,
      demoScenario:
        demoScenario ||
        profile?.demo_scenario ||
        (demoMode || profile?.demo_mode || demoModeEnabled
          ? 'hackathon_family'
          : ''),
    });

    if (demoMode || profile?.demo_mode || demoModeEnabled) {
      response.json(scriptedDemoReply || demoFlow.fallback);
      return;
    }

    if (isVertexAiConfigured()) {
      const memoryContext = await memoryStore.getResidentContext(
        resolvedResidentId,
      );
      const agentReply = await generatePresenceKeeperReply({
        conversation,
        profile,
        source,
        currentScreen,
        residentId: resolvedResidentId,
        audioInput,
        memoryContext,
        toolDeclarations: presenceKeeperToolDeclarations,
        executeTool: ({ toolCall, residentId: currentResidentId }) =>
          executeToolCall({
            toolCall,
            residentId: currentResidentId,
            memoryStore,
          }),
      });

      response.json(agentReply);
      return;
    }

    const fallbackReply = await generateLegacyGeminiReply({
      conversation,
      profile,
      source,
      currentScreen,
    });
    response.json(fallbackReply);
  } catch (error) {
    console.error('Agent response request failed:', error);
    response.status(502).json({
      error: 'Agent response request failed.',
      details: error.message,
    });
  }
});

app.get('/api/demo/hackathon-script', (_request, response) => {
  response.json({
    name: demoFlow.name,
    description: demoFlow.description,
    steps: demoFlow.steps,
    fallback: demoFlow.fallback,
  });
});

app.post('/api/voice/transcribe', async (request, response) => {
  const {
    audio_base64: audioBase64,
    mime_type: mimeType,
    sample_rate_hertz: sampleRateHertz,
    language_code: languageCode,
  } = request.body ?? {};

  if (!audioBase64 || typeof audioBase64 !== 'string') {
    response.status(400).json({
      error: 'Request body must include audio_base64.',
    });
    return;
  }

  try {
    const result = await transcribeAudio({
      audioBase64,
      mimeType,
      sampleRateHertz,
      languageCode,
    });
    response.json(result);
  } catch (error) {
    console.error('Speech-to-Text request failed:', error);
    response.status(502).json({
      error: 'Speech-to-Text request failed.',
      details: error.message,
    });
  }
});

app.post('/api/voice/speak', async (request, response) => {
  const {
    text,
    ssml,
    voice_name: voiceName,
    language_code: languageCode,
  } = request.body ?? {};

  if ((!text || typeof text !== 'string') && (!ssml || typeof ssml !== 'string')) {
    response.status(400).json({
      error: 'Request body must include text or ssml.',
    });
    return;
  }

  try {
    const result = await synthesizeSpeech({
      text,
      ssml,
      voiceName:
        voiceName || process.env.PREFERRED_JOURNEY_VOICE || 'en-US-Journey-F',
      languageCode,
    });
    response.json(result);
  } catch (error) {
    console.error('Text-to-Speech request failed:', error);
    response.status(502).json({
      error: 'Text-to-Speech request failed.',
      details: error.message,
    });
  }
});

app.get('/api/family/updates/:residentId', async (request, response) => {
  try {
    const updates = await memoryStore.fetchFamilyUpdates(
      request.params.residentId,
    );
    response.json({ updates });
  } catch (error) {
    console.error('Family updates fetch failed:', error);
    response.status(502).json({
      error: 'Family updates fetch failed.',
      details: error.message,
    });
  }
});

app.post('/api/stories/:residentId', async (request, response) => {
  try {
    const story = await memoryStore.saveStory(
      request.params.residentId,
      request.body ?? {},
    );
    response.status(201).json(story);
  } catch (error) {
    console.error('Story save failed:', error);
    response.status(502).json({
      error: 'Story save failed.',
      details: error.message,
    });
  }
});

app.post('/api/gemini/generate', async (request, response) => {
  const { contents, generationConfig } = request.body ?? {};

  if (!Array.isArray(contents) || contents.length === 0) {
    response.status(400).json({
      error: 'Request body must include a non-empty contents array.',
    });
    return;
  }

  if (!geminiApiKey) {
    response.status(503).json({
      error: 'Legacy Gemini proxy is not configured. Use Vertex AI instead.',
    });
    return;
  }

  try {
    const geminiResponse = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/${geminiModel}:generateContent`,
      {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'X-goog-api-key': geminiApiKey,
        },
        body: JSON.stringify({
          contents,
          generationConfig,
        }),
      },
    );

    const payload = await geminiResponse.json();
    response.status(geminiResponse.status).json(payload);
  } catch (error) {
    console.error('Gemini proxy request failed:', error);
    response.status(502).json({
      error: 'Gemini proxy request failed.',
    });
  }
});

app.listen(port, () => {
  console.log(`PresenceKeeper backend listening on port ${port}`);
});

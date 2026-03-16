import fs from 'fs';
import path from 'path';

import {
  getGoogleCloudAccessToken,
  getGoogleCloudLocation,
  getGoogleCloudProjectId,
  isGoogleCloudConfigured,
} from './google_cloud_auth.js';

function getEnv(name, fallback = '') {
  const value = process.env[name];
  return typeof value === 'string' ? value.trim() : fallback;
}

const defaultInstructionPath = path.resolve(
  process.cwd(),
  'config/presencekeeper_system_instruction.txt',
);

function loadSystemInstruction() {
  const configuredPath = getEnv('PRESENCEKEEPER_SYSTEM_INSTRUCTION_PATH');
  const resolvedPath = path.resolve(
    configuredPath || defaultInstructionPath,
  );
  return fs.readFileSync(resolvedPath, 'utf8').trim();
}

function escapeJsonForPrompt(value) {
  return JSON.stringify(value, null, 2);
}

function buildMemoryContext({ residentProfile, episodicMemories, familyUpdates }) {
  return `
Resident profile:
${escapeJsonForPrompt(residentProfile || {})}

Recent episodic memories:
${escapeJsonForPrompt(episodicMemories || [])}

Recent family updates:
${escapeJsonForPrompt(familyUpdates || [])}
`.trim();
}

function normalizeConversation(conversation = []) {
  return conversation
    .filter((turn) => typeof turn?.text === 'string' && turn.text.trim())
    .map((turn) => ({
      role: turn.speaker === 'assistant' ? 'model' : 'user',
      parts: [{ text: turn.text.trim() }],
    }));
}

function buildApplicationPrompt({
  residentName,
  currentScreen,
  source,
  profile,
  memoryContext,
  conversation,
}) {
  const careNotes = Array.isArray(profile?.care_notes)
    ? profile.care_notes.join('; ')
    : 'No additional care notes provided.';
  const assistantTurnCount = Array.isArray(conversation)
    ? conversation.filter(
        (turn) => turn?.speaker === 'assistant' && typeof turn?.text === 'string',
      ).length
    : 0;
  const isFirstInteraction =
    profile?.is_first_interaction == true || assistantTurnCount <= 1;

  return `
Assistant name: Leo
Resident name: ${residentName}
Current screen: ${currentScreen || 'home'}
Input source: ${source || 'unknown'}
Care notes: ${careNotes}
First interaction: ${isFirstInteraction ? 'yes' : 'no'}

Use the following retrieved memory context:
${memoryContext}

Return JSON only in this exact shape:
{
  "reply": "one short human-sounding spoken reply",
  "options": ["short option 1", "short option 2", "short option 3"],
  "status": "one very short live status string",
  "ssml": "<speak>optional spoken version with gentle pacing</speak>"
}

Constraints:
- reply must be under 28 words
- each option must be under 5 words
- status must be under 4 words
- ssml should include gentle pauses only when they improve spoken clarity
- the tone should feel distinctly African-rooted, especially Southern African in warmth and cadence, but never stereotyped or exaggerated
- do not mention internal tools or internal memory structures
- if a tool is needed, call it before giving the final JSON answer
- if this is the first interaction, introduce yourself as Leo naturally in the reply
`.trim();
}

function extractTextFromResponse(payload) {
  const parts = payload?.candidates?.[0]?.content?.parts || [];
  return parts
    .filter((part) => typeof part?.text === 'string')
    .map((part) => part.text)
    .join('\n')
    .trim();
}

function extractFunctionCalls(payload) {
  const parts = payload?.candidates?.[0]?.content?.parts || [];
  return parts
    .filter((part) => part?.functionCall?.name)
    .map((part) => part.functionCall);
}

function buildFallbackAgentReply(conversation, residentName) {
  const assistantTurnCount = conversation.filter(
    (turn) => turn?.speaker === 'assistant' && typeof turn?.text === 'string',
  ).length;
  const isFirstInteraction = assistantTurnCount <= 1;
  const lastUserTurn = [...conversation]
    .reverse()
    .find((turn) => turn?.speaker === 'user' && typeof turn?.text === 'string');
  const input = (lastUserTurn?.text || '').trim().toLowerCase();

  if (isFirstInteraction) {
    return {
      reply: `Hello ${residentName}, I’m Leo. I’m here with you this morning. How are you feeling right now?`,
      options: ['Feeling good', 'A bit tired', 'Need support'],
      status: 'Leo ready',
      ssml: `<speak>Hello ${residentName}, I’m Leo. <break time="800ms"/> I’m here with you this morning. <break time="800ms"/> How are you feeling right now?</speak>`,
    };
  }

  if (input.includes('pain') || input.includes('hurt') || input.includes('sore')) {
    return {
      reply: `I can hear the discomfort, ${residentName}. Is it sharp, dull, or starting to ease now?`,
      options: ['Sharp pain', 'Dull ache', 'Getting better'],
      status: 'Pain follow-up',
      ssml: `<speak>I can hear the discomfort, ${residentName}. <break time="800ms"/> Is it sharp, dull, or starting to ease now?</speak>`,
    };
  }

  if (input.includes('family') || input.includes('daughter') || input.includes('son')) {
    return {
      reply: `I can help you feel closer to family. Would you like an update, a message, or a shared memory?`,
      options: ['Family update', 'Send message', 'Shared memory'],
      status: 'Family ready',
      ssml: '<speak>I can help you feel closer to family. <break time="800ms"/> Would you like an update, a message, or a shared memory?</speak>',
    };
  }

  return {
    reply: `I’m Leo, and I’m right here with you, ${residentName}. What feels most important just now?`,
    options: ['How I feel', 'Today’s plan', 'Need support'],
    status: 'Leo listening',
    ssml: `<speak>I’m Leo, and I’m right here with you, ${residentName}. <break time="800ms"/> What feels most important just now?</speak>`,
  };
}

function normalizeAgentPayload(payload, conversation, residentName) {
  const text = extractTextFromResponse(payload);
  if (!text) {
    return buildFallbackAgentReply(conversation, residentName);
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
      return buildFallbackAgentReply(conversation, residentName);
    }

    return {
      reply,
      options,
      status: status || 'Response ready',
      ssml: ssml || `<speak>${reply}</speak>`,
    };
  } catch {
    return buildFallbackAgentReply(conversation, residentName);
  }
}

export function isVertexAiConfigured() {
  return Boolean(isGoogleCloudConfigured() && getGoogleCloudProjectId());
}

async function callVertexGenerateContent(body) {
  const accessToken = await getGoogleCloudAccessToken();
  const projectId = getGoogleCloudProjectId();
  const location = getGoogleCloudLocation();
  const model = getEnv('VERTEX_MODEL', 'gemini-2.5-flash');
  const endpoint =
    `https://${location}-aiplatform.googleapis.com/v1/projects/${projectId}/locations/${location}` +
    `/publishers/google/models/${model}:generateContent`;

  const response = await fetch(endpoint, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${accessToken}`,
      'Content-Type': 'application/json; charset=utf-8',
    },
    body: JSON.stringify(body),
  });

  const payload = await response.json();
  if (!response.ok) {
    throw new Error(
      `Vertex AI request failed: ${response.status} ${JSON.stringify(payload)}`,
    );
  }

  return payload;
}

export async function generatePresenceKeeperReply({
  conversation,
  profile,
  source,
  currentScreen,
  residentId,
  audioInput,
  memoryContext,
  toolDeclarations,
  executeTool,
}) {
  const residentName = profile?.name || 'the resident';
  const systemInstruction = loadSystemInstruction();

  const contents = [
    {
      role: 'user',
      parts: [
        {
          text: buildApplicationPrompt({
            residentName,
            currentScreen,
            source,
            profile,
            memoryContext: buildMemoryContext(memoryContext),
            conversation,
          }),
        },
      ],
    },
    ...normalizeConversation(conversation),
  ];

  if (audioInput?.data && audioInput?.mimeType) {
    contents.push({
      role: 'user',
      parts: [
        {
          inlineData: {
            mimeType: audioInput.mimeType,
            data: audioInput.data,
          },
        },
      ],
    });
  }

  let responsePayload = await callVertexGenerateContent({
    systemInstruction: {
      parts: [{ text: systemInstruction }],
    },
    contents,
    tools: [
      {
        functionDeclarations: toolDeclarations,
      },
    ],
    generationConfig: {
      temperature: 0.5,
      topP: 0.9,
      maxOutputTokens: 700,
    },
  });

  for (let i = 0; i < 3; i += 1) {
    const functionCalls = extractFunctionCalls(responsePayload);
    if (functionCalls.length === 0) {
      break;
    }

    for (const functionCall of functionCalls) {
      const toolResult = await executeTool({
        toolCall: functionCall,
        residentId,
      });

      contents.push({
        role: 'model',
        parts: [{ functionCall }],
      });
      contents.push({
        role: 'user',
        parts: [
          {
            functionResponse: {
              name: functionCall.name,
              response: {
                name: functionCall.name,
                content: toolResult,
              },
            },
          },
        ],
      });
    }

    responsePayload = await callVertexGenerateContent({
      systemInstruction: {
        parts: [{ text: systemInstruction }],
      },
      contents,
      tools: [
        {
          functionDeclarations: toolDeclarations,
        },
      ],
      generationConfig: {
        temperature: 0.5,
        topP: 0.9,
        maxOutputTokens: 700,
      },
    });
  }

  return normalizeAgentPayload(responsePayload, conversation, residentName);
}

function toObject(args) {
  if (!args) {
    return {};
  }

  if (typeof args === 'string') {
    try {
      return JSON.parse(args);
    } catch {
      return {};
    }
  }

  if (typeof args === 'object') {
    return args;
  }

  return {};
}

export const presenceKeeperToolDeclarations = [
  {
    name: 'save_story',
    description:
      'Save a meaningful user story, family memory, or life moment into long-term memory.',
    parameters: {
      type: 'object',
      properties: {
        title: { type: 'string' },
        summary: { type: 'string' },
        people: {
          type: 'array',
          items: { type: 'string' },
        },
        tags: {
          type: 'array',
          items: { type: 'string' },
        },
        emotionalTone: { type: 'string' },
        approximateDate: { type: 'string' },
      },
      required: ['title', 'summary'],
    },
  },
  {
    name: 'fetch_family_updates',
    description: 'Fetch recent family updates relevant to the current resident.',
    parameters: {
      type: 'object',
      properties: {
        limit: { type: 'integer' },
      },
    },
  },
  {
    name: 'flag_safety_concern',
    description:
      'Record a safety concern when the resident expresses crisis, confusion, urgent pain, or risk.',
    parameters: {
      type: 'object',
      properties: {
        severity: { type: 'string' },
        summary: { type: 'string' },
        recommendedAction: { type: 'string' },
      },
      required: ['severity', 'summary'],
    },
  },
];

export async function executeToolCall({
  toolCall,
  residentId,
  memoryStore,
}) {
  const args = toObject(toolCall.args);

  switch (toolCall.name) {
    case 'save_story':
      return memoryStore.saveStory(residentId, {
        title: args.title || 'Story captured',
        summary: args.summary || '',
        people: Array.isArray(args.people) ? args.people : [],
        tags: Array.isArray(args.tags) ? args.tags : [],
        emotionalTone: args.emotionalTone || 'unknown',
        approximateDate: args.approximateDate || '',
      });
    case 'fetch_family_updates':
      return memoryStore.fetchFamilyUpdates(residentId, args.limit || 5);
    case 'flag_safety_concern':
      return memoryStore.flagSafetyConcern(residentId, {
        severity: args.severity || 'medium',
        summary: args.summary || 'Safety concern raised.',
        recommendedAction: args.recommendedAction || 'Review with family or caregiver.',
      });
    default:
      throw new Error(`Unknown tool call: ${toolCall.name}`);
  }
}

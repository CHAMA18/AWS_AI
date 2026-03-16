import { getGoogleCloudAccessToken, getGoogleCloudProjectId, isGoogleCloudConfigured } from './google_cloud_auth.js';

function getEnv(name, fallback = '') {
  const value = process.env[name];
  return typeof value === 'string' ? value.trim() : fallback;
}

function makeTimestampValue(date = new Date()) {
  return { timestampValue: date.toISOString() };
}

function toFirestoreValue(value) {
  if (value === null || value === undefined) {
    return { nullValue: null };
  }

  if (value instanceof Date) {
    return makeTimestampValue(value);
  }

  if (Array.isArray(value)) {
    return {
      arrayValue: {
        values: value.map((item) => toFirestoreValue(item)),
      },
    };
  }

  switch (typeof value) {
    case 'string':
      return { stringValue: value };
    case 'boolean':
      return { booleanValue: value };
    case 'number':
      return Number.isInteger(value)
        ? { integerValue: String(value) }
        : { doubleValue: value };
    case 'object':
      return {
        mapValue: {
          fields: Object.fromEntries(
            Object.entries(value).map(([key, nestedValue]) => [
              key,
              toFirestoreValue(nestedValue),
            ]),
          ),
        },
      };
    default:
      return { stringValue: String(value) };
  }
}

function fromFirestoreValue(value) {
  if (!value || typeof value !== 'object') {
    return null;
  }

  if ('stringValue' in value) return value.stringValue;
  if ('booleanValue' in value) return value.booleanValue;
  if ('integerValue' in value) return Number(value.integerValue);
  if ('doubleValue' in value) return Number(value.doubleValue);
  if ('timestampValue' in value) return value.timestampValue;
  if ('nullValue' in value) return null;
  if ('arrayValue' in value) {
    return (value.arrayValue.values || []).map((item) => fromFirestoreValue(item));
  }
  if ('mapValue' in value) {
    const fields = value.mapValue.fields || {};
    return Object.fromEntries(
      Object.entries(fields).map(([key, nestedValue]) => [
        key,
        fromFirestoreValue(nestedValue),
      ]),
    );
  }

  return null;
}

function fromFirestoreDocument(document) {
  if (!document) {
    return null;
  }

  return {
    id: document.name?.split('/').pop() || null,
    ...Object.fromEntries(
      Object.entries(document.fields || {}).map(([key, value]) => [
        key,
        fromFirestoreValue(value),
      ]),
    ),
  };
}

function collectionIds() {
  return {
    residents: getEnv('FIRESTORE_RESIDENTS_COLLECTION', 'residents'),
    stories: getEnv('FIRESTORE_STORIES_COLLECTION', 'stories'),
    episodic: getEnv('FIRESTORE_EPISODIC_COLLECTION', 'episodicMemories'),
    familyUpdates: getEnv('FIRESTORE_FAMILY_UPDATES_COLLECTION', 'familyUpdates'),
    safetyConcerns: getEnv('FIRESTORE_SAFETY_COLLECTION', 'safetyConcerns'),
  };
}

class FirestoreMemoryStore {
  constructor() {
    this.projectId = getGoogleCloudProjectId();
    this.databaseBase = `https://firestore.googleapis.com/v1/projects/${this.projectId}/databases/(default)/documents`;
    this.collections = collectionIds();
  }

  async request(url, options = {}) {
    const accessToken = await getGoogleCloudAccessToken();
    const response = await fetch(url, {
      ...options,
      headers: {
        Authorization: `Bearer ${accessToken}`,
        'Content-Type': 'application/json; charset=utf-8',
        ...(options.headers || {}),
      },
    });

    if (response.status === 404) {
      return null;
    }

    const payload = await response.json();
    if (!response.ok) {
      throw new Error(
        `Firestore request failed: ${response.status} ${JSON.stringify(payload)}`,
      );
    }

    return payload;
  }

  residentDocumentUrl(residentId) {
    return `${this.databaseBase}/${this.collections.residents}/${encodeURIComponent(residentId)}`;
  }

  subcollectionBaseUrl(residentId, collectionId) {
    return `${this.residentDocumentUrl(residentId)}/${collectionId}`;
  }

  async getResidentProfile(residentId) {
    const payload = await this.request(this.residentDocumentUrl(residentId));
    return fromFirestoreDocument(payload);
  }

  async runSubcollectionQuery(residentId, collectionId, limit = 5) {
    const parent = `${this.databaseBase}/${this.collections.residents}/${encodeURIComponent(residentId)}`;
    const payload = await this.request(`${this.databaseBase}:runQuery`, {
      method: 'POST',
      body: JSON.stringify({
        parent,
        structuredQuery: {
          from: [{ collectionId }],
          orderBy: [
            {
              field: { fieldPath: 'createdAt' },
              direction: 'DESCENDING',
            },
          ],
          limit,
        },
      }),
    });

    if (!Array.isArray(payload)) {
      return [];
    }

    return payload
      .map((item) => fromFirestoreDocument(item.document))
      .filter(Boolean);
  }

  async createSubcollectionDocument(residentId, collectionId, data) {
    const payload = await this.request(this.subcollectionBaseUrl(residentId, collectionId), {
      method: 'POST',
      body: JSON.stringify({
        fields: Object.fromEntries(
          Object.entries({
            ...data,
            createdAt: data.createdAt || new Date(),
          }).map(([key, value]) => [key, toFirestoreValue(value)]),
        ),
      }),
    });

    return fromFirestoreDocument(payload);
  }

  async getResidentContext(residentId) {
    const [residentProfile, episodicMemories, familyUpdates] = await Promise.all([
      this.getResidentProfile(residentId).catch(() => null),
      this.runSubcollectionQuery(residentId, this.collections.episodic, 6).catch(() => []),
      this.runSubcollectionQuery(residentId, this.collections.familyUpdates, 5).catch(() => []),
    ]);

    return {
      residentProfile,
      episodicMemories,
      familyUpdates,
    };
  }

  async saveStory(residentId, story) {
    const storyDocument = await this.createSubcollectionDocument(
      residentId,
      this.collections.stories,
      story,
    );

    await this.createSubcollectionDocument(
      residentId,
      this.collections.episodic,
      {
        type: 'story',
        title: story.title || 'Story captured',
        summary: story.summary || '',
        tags: story.tags || [],
        emotionalTone: story.emotionalTone || null,
      },
    );

    return storyDocument;
  }

  async fetchFamilyUpdates(residentId) {
    return this.runSubcollectionQuery(residentId, this.collections.familyUpdates, 8);
  }

  async flagSafetyConcern(residentId, concern) {
    return this.createSubcollectionDocument(
      residentId,
      this.collections.safetyConcerns,
      concern,
    );
  }
}

class InMemoryMemoryStore {
  constructor() {
    this.residents = new Map();
  }

  ensureResident(residentId) {
    if (!this.residents.has(residentId)) {
      this.residents.set(residentId, {
        residentProfile: null,
        episodicMemories: [],
        familyUpdates: [],
        stories: [],
        safetyConcerns: [],
      });
    }

    return this.residents.get(residentId);
  }

  async getResidentContext(residentId) {
    const resident = this.ensureResident(residentId);
    return {
      residentProfile: resident.residentProfile,
      episodicMemories: resident.episodicMemories.slice(-6).reverse(),
      familyUpdates: resident.familyUpdates.slice(-5).reverse(),
    };
  }

  async saveStory(residentId, story) {
    const resident = this.ensureResident(residentId);
    const enrichedStory = {
      id: `story-${Date.now()}`,
      createdAt: new Date().toISOString(),
      ...story,
    };
    resident.stories.push(enrichedStory);
    resident.episodicMemories.push({
      id: `episode-${Date.now()}`,
      createdAt: enrichedStory.createdAt,
      type: 'story',
      title: story.title || 'Story captured',
      summary: story.summary || '',
      tags: story.tags || [],
    });
    return enrichedStory;
  }

  async fetchFamilyUpdates(residentId) {
    const resident = this.ensureResident(residentId);
    return resident.familyUpdates.slice(-8).reverse();
  }

  async flagSafetyConcern(residentId, concern) {
    const resident = this.ensureResident(residentId);
    const record = {
      id: `concern-${Date.now()}`,
      createdAt: new Date().toISOString(),
      ...concern,
    };
    resident.safetyConcerns.push(record);
    return record;
  }
}

let memoryStoreInstance = null;

export function createMemoryStore() {
  if (!memoryStoreInstance) {
    memoryStoreInstance =
      isGoogleCloudConfigured() && getGoogleCloudProjectId()
        ? new FirestoreMemoryStore()
        : new InMemoryMemoryStore();
  }

  return memoryStoreInstance;
}

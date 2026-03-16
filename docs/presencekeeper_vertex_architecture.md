# PresenceKeeper Vertex Architecture

This repo now includes the backend foundation for the phased build:

## Phase 1: Google Cloud and Vertex AI

- Vertex-backed orchestration in [server/services/vertex_ai.js](/Users/chunguchama/presencekeeper/server/services/vertex_ai.js)
- Service-account auth in [server/services/google_cloud_auth.js](/Users/chunguchama/presencekeeper/server/services/google_cloud_auth.js)
- System instruction file in [server/config/presencekeeper_system_instruction.txt](/Users/chunguchama/presencekeeper/server/config/presencekeeper_system_instruction.txt)

## Phase 2: Memory architecture

- Firestore-backed memory store in [server/services/firestore_memory_store.js](/Users/chunguchama/presencekeeper/server/services/firestore_memory_store.js)
- Resident context retrieval for profile, episodic memory, and family updates
- Tool execution for `save_story`, `fetch_family_updates`, and `flag_safety_concern`

## Phase 3: Voice and audio

- Speech-to-Text endpoint: `POST /api/voice/transcribe`
- Text-to-Speech endpoint: `POST /api/voice/speak`
- Preferred Journey voice controlled by `PREFERRED_JOURNEY_VOICE`

## Phase 4: Application layer

- Main backend entry point: [server/index.js](/Users/chunguchama/presencekeeper/server/index.js)
- Flutter endpoint config: [lib/config/gemini_config.dart](/Users/chunguchama/presencekeeper/lib/config/gemini_config.dart)

## Phase 5: Privacy and security

- Server-side model access only
- Firestore and Vertex access through a Google service account
- Environment-driven configuration in [server/.env.example](/Users/chunguchama/presencekeeper/server/.env.example)

## Remaining setup required

This backend is implemented, but it still requires real Google Cloud configuration before it can operate:

- a Google Cloud project with Vertex AI, Firestore, Speech-to-Text, and Text-to-Speech enabled
- a service account with the required IAM permissions
- Firestore created in Native mode
- `server/.env` populated with project ID and service-account credentials

The current default Vertex model in code is `gemini-2.5-flash`. If you specifically need a Gemini 1.5 model, set `VERTEX_MODEL` explicitly in `server/.env`.

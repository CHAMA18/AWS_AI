# presencekeeper

A new Flutter project.

## PresenceKeeper backend

This repo now contains a backend foundation for:

- Vertex AI chat orchestration
- Firestore-backed memory retrieval
- tool calling for story capture, family updates, and safety flags
- Cloud Speech-to-Text for transcription
- Cloud Text-to-Speech Journey voices for spoken replies

The backend lives in [server/index.js](/Users/chunguchama/presencekeeper/server/index.js) and the reusable Google Cloud service modules live under [server/services](/Users/chunguchama/presencekeeper/server/services).

## Vertex AI setup

Do not ship a Gemini API key in the Flutter app, especially on web. This repo now includes a minimal proxy in [server/index.js](/Users/chunguchama/presencekeeper/server/index.js) so the key can stay server-side.

1. Install the proxy dependencies:
   `cd server && npm install`
2. Create your server env file:
   `cp .env.example .env`
3. Configure Google Cloud service-account access and Vertex AI in `server/.env`
4. Start the backend:
   `npm start`
5. Point Flutter at the proxy:
   `flutter run --dart-define=GEMINI_PROXY_URL=http://localhost:8080`

The Flutter client should use [lib/config/gemini_config.dart](/Users/chunguchama/presencekeeper/lib/config/gemini_config.dart) and call the proxy endpoint instead of Gemini directly.

The backend supports a legacy Gemini API-key route, but the preferred setup is Vertex AI with:

- `GOOGLE_CLOUD_PROJECT`
- `GOOGLE_SERVICE_ACCOUNT_PATH` or `GOOGLE_SERVICE_ACCOUNT_JSON`
- `VERTEX_LOCATION`
- `VERTEX_MODEL`
- Firestore collections for resident memory
- `PREFERRED_JOURNEY_VOICE` for TTS

## Hackathon demo mode

This repo now includes a scripted hackathon flow for Leo so you can run a reliable stage demo without depending on live model variability.

Files:

- [server/config/hackathon_demo_flow.json](/Users/chunguchama/presencekeeper/server/config/hackathon_demo_flow.json)
- [docs/hackathon_demo_script.md](/Users/chunguchama/presencekeeper/docs/hackathon_demo_script.md)

To force the backend into scripted demo responses, set:

`DEMO_MODE=true`

You can also trigger it per request by sending:

- `demo_mode: true`
- `demo_scenario: "hackathon_family"`

## Fine-Tuning

Provider-side fine-tuning cannot be executed from this Flutter repo alone. A runbook and starter dataset builder are included here:

- [docs/fine_tuning_runbook.md](/Users/chunguchama/presencekeeper/docs/fine_tuning_runbook.md)
- [scripts/build_finetune_dataset.js](/Users/chunguchama/presencekeeper/scripts/build_finetune_dataset.js)

Generate the starter dataset with:

`node scripts/build_finetune_dataset.js`

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

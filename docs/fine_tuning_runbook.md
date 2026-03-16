# Fine-Tuning Runbook

This repo cannot perform provider-side fine-tuning by itself. Actual model adaptation must be run on the model provider's platform with your credentials, billing, and training job APIs.

What this repo now provides:

1. A baseline dataset builder:
   [scripts/build_finetune_dataset.js](/Users/chunguchama/presencekeeper/scripts/build_finetune_dataset.js)
2. A recommended conversational format:
   Chat-style `messages` examples in JSONL
3. A concrete workflow for external fine-tuning

## 1. Build the dataset

Run:

```bash
node scripts/build_finetune_dataset.js
```

This writes:

```text
training_data/presencekeeper_agent_finetune.jsonl
```

## 2. Expand the dataset before training

The included dataset is only a starter. For real adaptation you should add hundreds or thousands of high-quality examples covering:

- health check-ins
- family connection
- memory prompts
- medication reminders
- emotional reassurance
- interruption recovery
- clarification questions
- safety-sensitive escalation

Each example should show the exact tone you want:

- warm
- concise
- natural when spoken aloud
- not robotic
- not repetitive

## 3. Provider-side fine-tuning workflow

The exact commands depend on the provider you choose, but the process is:

1. Export a JSONL dataset
2. Validate schema against the provider's fine-tuning format
3. Upload the dataset to the provider
4. Create a fine-tuning job
5. Evaluate the resulting model on a held-out test set
6. Route your backend to the tuned model if quality is better

### Vertex AI runner included here

This repo now includes a direct runner for Gemini tuning jobs on Vertex AI:

`scripts/run_vertex_gemini_tuning.js`

It can:

1. authenticate with a Google service account
2. upload the local JSONL dataset to GCS if needed
3. create a Vertex AI `tuningJobs` request

Required environment variables:

- `GOOGLE_CLOUD_PROJECT`
- `GOOGLE_SERVICE_ACCOUNT_JSON` or `GOOGLE_SERVICE_ACCOUNT_PATH`
- `GCS_BUCKET` if uploading the local dataset

Optional environment variables:

- `VERTEX_LOCATION` default: `global`
- `VERTEX_BASE_MODEL` default: `gemini-2.5-flash`
- `VERTEX_TRAINING_DATASET_URI` to skip local upload and use an existing `gs://...` dataset path
- `VERTEX_VALIDATION_DATASET_URI`
- `VERTEX_TUNED_MODEL_DISPLAY_NAME`
- `VERTEX_EPOCH_COUNT`
- `VERTEX_LEARNING_RATE_MULTIPLIER`
- `VERTEX_ADAPTER_SIZE`
- `LOCAL_TRAINING_DATASET`
- `GCS_OBJECT_NAME`

Run it with:

```bash
node scripts/run_vertex_gemini_tuning.js
```

## 4. Important constraints

- Fine-tuning does not replace backend orchestration
- You still need retrieval, memory, and app context injection
- Safety behavior should remain rule-based in the backend where possible
- Voice quality is separate from reasoning quality; premium voice usually requires a separate TTS or speech model pipeline

## 5. Recommended next step

After fine-tuning, update [server/index.js](/Users/chunguchama/presencekeeper/server/index.js) to:

- target the tuned model identifier
- keep using backend prompt orchestration
- keep passing live app context and conversation state

That gives you model-level adaptation plus application-level intelligence, which is the correct architecture.

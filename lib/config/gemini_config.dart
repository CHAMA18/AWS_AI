class GeminiConfig {
  const GeminiConfig._();

  static const proxyBaseUrl = String.fromEnvironment(
    'GEMINI_PROXY_URL',
    defaultValue: 'http://localhost:8080',
  );

  static const model = 'gemini-2.0-flash';

  static String get agentRespondEndpoint => '$proxyBaseUrl/api/agent/respond';
  static String get voiceTranscribeEndpoint => '$proxyBaseUrl/api/voice/transcribe';
  static String get voiceSpeakEndpoint => '$proxyBaseUrl/api/voice/speak';

  static String familyUpdatesEndpoint(String residentId) =>
      '$proxyBaseUrl/api/family/updates/$residentId';

  static String storyCreateEndpoint(String residentId) =>
      '$proxyBaseUrl/api/stories/$residentId';

  static bool get isConfigured => proxyBaseUrl.isNotEmpty;
}

import 'voice_reply_service_base.dart';

class _StubVoiceReplyService implements VoiceReplyService {
  @override
  Future<void> initialize({
    required void Function() onStart,
    required void Function() onComplete,
    required void Function() onCancel,
    required void Function(String message) onError,
  }) async {}

  @override
  bool get isAvailable => false;

  @override
  Future<void> speak(String message) async {}

  @override
  Future<void> stop() async {}
}

VoiceReplyService createVoiceReplyServiceImpl() => _StubVoiceReplyService();

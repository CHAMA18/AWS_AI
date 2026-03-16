abstract class VoiceReplyService {
  Future<void> initialize({
    required void Function() onStart,
    required void Function() onComplete,
    required void Function() onCancel,
    required void Function(String message) onError,
  });

  Future<void> speak(String message);

  Future<void> stop();

  bool get isAvailable;
}

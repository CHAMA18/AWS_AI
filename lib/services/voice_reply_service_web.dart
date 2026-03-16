import 'dart:html' as html;

import 'voice_reply_service_base.dart';

class _WebVoiceReplyService implements VoiceReplyService {
  html.SpeechSynthesisVoice? _preferredVoice;
  late void Function() _onStart;
  late void Function() _onComplete;
  late void Function() _onCancel;
  late void Function(String message) _onError;

  @override
  Future<void> initialize({
    required void Function() onStart,
    required void Function() onComplete,
    required void Function() onCancel,
    required void Function(String message) onError,
  }) async {
    _onStart = onStart;
    _onComplete = onComplete;
    _onCancel = onCancel;
    _onError = onError;
    _preferredVoice = _pickBestVoice();
  }

  @override
  bool get isAvailable => html.window.speechSynthesis != null;

  @override
  Future<void> speak(String message) async {
    final synthesis = html.window.speechSynthesis;
    if (synthesis == null || message.trim().isEmpty) {
      return;
    }

    await stop();

    final utterance = html.SpeechSynthesisUtterance(message)
      ..lang = 'en-US'
      ..pitch = 1.02
      ..rate = 0.9
      ..volume = 1;

    if (_preferredVoice != null) {
      utterance.voice = _preferredVoice;
    }

    utterance.onStart.listen((_) => _onStart());
    utterance.onEnd.listen((_) => _onComplete());
    utterance.onError.listen((_) => _onError('Speech synthesis failed.'));

    synthesis.speak(utterance);
  }

  html.SpeechSynthesisVoice? _pickBestVoice() {
    final synthesis = html.window.speechSynthesis;
    if (synthesis == null) {
      return null;
    }

    final voices = synthesis.getVoices();
    if (voices.isEmpty) {
      return null;
    }

    for (final voice in voices) {
      final lang = voice.lang ?? '';
      if (lang.startsWith('en-ZA') ||
          lang.startsWith('en-NG') ||
          lang.startsWith('en-KE') ||
          lang.startsWith('en-GH')) {
        return voice;
      }
    }

    const preferredNames = [
      'Google UK English Female',
      'Microsoft Natasha Online',
      'Microsoft Leah Online',
      'Microsoft Clara Online',
      'Google UK English Male',
      'Google US English',
      'Microsoft Aria Online',
      'Microsoft Jenny Online',
      'Samantha',
      'Ava',
      'Allison',
    ];

    for (final preferred in preferredNames) {
      for (final voice in voices) {
        final name = voice.name ?? '';
        final lang = voice.lang ?? '';
        if (name.contains(preferred) && lang.startsWith('en')) {
          return voice;
        }
      }
    }

    for (final voice in voices) {
      final lang = voice.lang ?? '';
      if (lang.startsWith('en-GB')) {
        return voice;
      }
    }

    for (final voice in voices) {
      final lang = voice.lang ?? '';
      if (lang.startsWith('en-US')) {
        return voice;
      }
    }

    for (final voice in voices) {
      final lang = voice.lang ?? '';
      if (lang.startsWith('en')) {
        return voice;
      }
    }

    return voices.first;
  }

  @override
  Future<void> stop() async {
    final synthesis = html.window.speechSynthesis;
    if (synthesis == null) {
      return;
    }

    if ((synthesis.speaking ?? false) || (synthesis.pending ?? false)) {
      synthesis.cancel();
      _onCancel();
    }

  }
}

VoiceReplyService createVoiceReplyServiceImpl() => _WebVoiceReplyService();

import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../config/gemini_config.dart';
import '../services/voice_reply_service.dart';

class FamilyGeminiSection extends StatefulWidget {
  const FamilyGeminiSection({super.key});

  @override
  State<FamilyGeminiSection> createState() => _FamilyGeminiSectionState();
}

class _FamilyGeminiSectionState extends State<FamilyGeminiSection>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _rotationController;
  final stt.SpeechToText _speech = stt.SpeechToText();
  final VoiceReplyService _voiceReplyService = createVoiceReplyService();

  String _questionText =
      "Good morning. I'm Leo. Margaret seems quieter today. Would you like to check in, review her health, or send a message?";
  String _statusText = 'Tap the microphone to speak with Leo.';
  String _recognizedText = '';
  String _lastSubmittedTranscript = '';
  String _spokenReply = '';
  final List<_ConversationTurn> _conversation = [
    const _ConversationTurn(
      speaker: 'assistant',
      text:
          "Good morning. I'm Leo. Margaret seems quieter today. Would you like to check in, review her health, or send a message?",
    ),
  ];
  bool _isListening = false;
  bool _speechReady = false;
  bool _isSendingToGemini = false;
  bool _isSpeaking = false;
  bool _ttsReady = false;
  List<_FamilyOption> _responseOptions = const [
    _FamilyOption(
      label: 'Check on Margaret',
      icon: Icons.favorite_outline_rounded,
    ),
    _FamilyOption(
      label: 'Review health',
      icon: Icons.monitor_heart_outlined,
    ),
    _FamilyOption(
      label: 'Send a message',
      icon: Icons.chat_bubble_outline_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
    _prepareSpeech();
    _prepareTts();
  }

  @override
  void dispose() {
    _speech.stop();
    _voiceReplyService.stop();
    _pulseController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  Future<void> _prepareTts() async {
    await _voiceReplyService.initialize(
      onStart: () {
        if (!mounted) {
          return;
        }
        setState(() {
          _isSpeaking = true;
          _statusText = 'Leo is speaking...';
        });
      },
      onComplete: () {
        if (!mounted) {
          return;
        }
        setState(() {
          _isSpeaking = false;
          _statusText = 'Voice response captured.';
        });
      },
      onCancel: () {
        if (!mounted) {
          return;
        }
        setState(() {
          _isSpeaking = false;
        });
      },
      onError: (message) {
        if (!mounted) {
          return;
        }
        setState(() {
          _isSpeaking = false;
          _statusText = message;
        });
      },
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _ttsReady = _voiceReplyService.isAvailable;
    });
  }

  Future<void> _prepareSpeech() async {
    final speechReady = await _speech.initialize(
      onStatus: _handleSpeechStatus,
      onError: (error) {
        if (!mounted) {
          return;
        }
        setState(() {
          _isListening = false;
          _statusText = 'Microphone error: ${error.errorMsg}';
        });
      },
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _speechReady = speechReady;
      if (!speechReady) {
        _statusText = 'Speech recognition is not available on this device.';
      }
    });
  }

  void _handleSpeechStatus(String status) {
    if (!mounted) {
      return;
    }

    final lowerStatus = status.toLowerCase();

    if (lowerStatus == 'listening') {
      setState(() {
        _isListening = true;
        _statusText = 'Listening... speak now.';
      });
      return;
    }

    if (lowerStatus == 'done' || lowerStatus == 'notlistening') {
      setState(() {
        _isListening = false;
      });

      final transcript = _recognizedText.trim();
      if (transcript.isNotEmpty && transcript != _lastSubmittedTranscript) {
        _submitUserInput(transcript, source: 'voice');
      } else {
        setState(() {
          _statusText = 'I did not catch that. Tap the microphone and try again.';
        });
      }
    }
  }

  Future<void> _toggleListening() async {
    if (_isSendingToGemini) {
      return;
    }

    if (_isSpeaking) {
      await _voiceReplyService.stop();
    }

    if (_isListening) {
      await _speech.stop();
      return;
    }

    if (!_speechReady) {
      await _prepareSpeech();
      if (!_speechReady) {
        return;
      }
    }

    setState(() {
      _recognizedText = '';
      _lastSubmittedTranscript = '';
      _statusText = 'Listening... speak now.';
    });

    await _speech.listen(
      listenMode: stt.ListenMode.confirmation,
      partialResults: true,
      onResult: (result) {
        if (!mounted) {
          return;
        }

        setState(() {
          _recognizedText = result.recognizedWords;
          _isListening = !result.finalResult;
          _statusText = result.recognizedWords.trim().isEmpty
              ? 'Listening... speak now.'
              : 'Heard: ${result.recognizedWords.trim()}';
        });

        final transcript = result.recognizedWords.trim();
        if (result.finalResult &&
            transcript.isNotEmpty &&
            transcript != _lastSubmittedTranscript) {
          _submitUserInput(transcript, source: 'voice');
        }
      },
    );
  }

  Future<void> _submitUserInput(String input, {required String source}) async {
    final trimmed = input.trim();
    if (_isSendingToGemini || !GeminiConfig.isConfigured || trimmed.isEmpty) {
      return;
    }

    if (_isSpeaking) {
      await _voiceReplyService.stop();
    }

    final nextConversation = List<_ConversationTurn>.from(_conversation)
      ..add(_ConversationTurn(speaker: 'user', text: trimmed));

    setState(() {
      _isListening = false;
      _isSendingToGemini = true;
      _lastSubmittedTranscript = trimmed;
      _recognizedText = source == 'voice' ? trimmed : '';
      _statusText = source == 'voice'
          ? 'Thinking about your response...'
          : 'Leo is responding...';
      _conversation
        ..clear()
        ..addAll(nextConversation);
    });

    final body = jsonEncode({
      'conversation': nextConversation
          .map((turn) => {'speaker': turn.speaker, 'text': turn.text})
          .toList(),
      'profile': {
        'name': 'Family Caregiver',
        'demo_mode': true,
        'demo_scenario': 'hackathon_family',
        'care_notes': [
          'Family dashboard companion',
          'Support family check-ins and coordination',
          'Reference Margaret Roberts when relevant',
          'Use concise, spoken-friendly responses',
        ],
      },
      'source': source,
      'current_screen': 'family_home_dashboard',
      'demo_mode': true,
      'demo_scenario': 'hackathon_family',
    });

    try {
      final response = await http.post(
        Uri.parse(GeminiConfig.agentRespondEndpoint),
        headers: const {'Content-Type': 'application/json'},
        body: body,
      );

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw Exception('Gemini request failed with ${response.statusCode}');
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final options = (decoded['options'] as List<dynamic>? ?? [])
          .whereType<String>()
          .take(3)
          .toList();
      final liveStatus = (decoded['status'] as String?)?.trim();

      if (!mounted) {
        return;
      }

      setState(() {
        final reply = (decoded['reply'] as String?)?.trim();
        _questionText = reply?.isNotEmpty == true ? reply! : _questionText;
        _spokenReply = _questionText;
        _responseOptions = _buildOptionsFromGemini(options);
        _statusText = liveStatus?.isNotEmpty == true
            ? liveStatus!
            : 'Voice response captured.';
        _conversation.add(
          _ConversationTurn(speaker: 'assistant', text: _questionText),
        );
      });
      await _speakReply(_spokenReply);
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _questionText =
            'I heard "$trimmed". Would you like me to help you check in, review Margaret\'s health, or draft a message?';
        _spokenReply = _questionText;
        _responseOptions = const [
          _FamilyOption(
            label: 'Check in now',
            icon: Icons.favorite_outline_rounded,
          ),
          _FamilyOption(
            label: 'Review health',
            icon: Icons.monitor_heart_outlined,
          ),
          _FamilyOption(
            label: 'Draft message',
            icon: Icons.edit_note_rounded,
          ),
        ];
        _statusText = 'Voice response captured.';
        _conversation.add(
          _ConversationTurn(speaker: 'assistant', text: _questionText),
        );
      });
      await _speakReply(_spokenReply);
    } finally {
      if (mounted) {
        setState(() {
          _isSendingToGemini = false;
        });
      }
    }
  }

  Future<void> _speakReply(String message) async {
    if (!_ttsReady || message.trim().isEmpty) {
      return;
    }

    await _voiceReplyService.stop();
    await _voiceReplyService.speak(message);
  }

  List<_FamilyOption> _buildOptionsFromGemini(List<String> options) {
    const fallback = [
      _FamilyOption(
        label: 'Check in now',
        icon: Icons.favorite_outline_rounded,
      ),
      _FamilyOption(
        label: 'Review health',
        icon: Icons.monitor_heart_outlined,
      ),
      _FamilyOption(
        label: 'Draft message',
        icon: Icons.edit_note_rounded,
      ),
    ];

    if (options.length < 3) {
      return fallback;
    }

    const icons = [
      Icons.favorite_outline_rounded,
      Icons.monitor_heart_outlined,
      Icons.chat_bubble_outline_rounded,
    ];

    return List<_FamilyOption>.generate(
      3,
      (index) => _FamilyOption(label: options[index], icon: icons[index]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const primary = Color(0xFF4A6741);
    final serenityBlue = isDark
        ? const Color(0xFF50697B)
        : const Color(0xFFB9CEDC);
    final cardBorder = isDark
        ? const Color(0xFF2C3A4B)
        : const Color(0xFFE8EFE1);
    final cardShadow = isDark
        ? const Color(0x26000000)
        : const Color(0x14000000);
    final textDark = isDark ? const Color(0xFFF1F5FB) : const Color(0xFF1F2937);
    final textMuted = isDark
        ? const Color(0xFF94A6BA)
        : const Color(0xFF64748B);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(
          children: [
            AnimatedBuilder(
              animation: Listenable.merge([
                _pulseController,
                _rotationController,
              ]),
              builder: (context, child) {
                final pulse = Curves.easeInOut.transform(_pulseController.value);
                final outerScale = 1 + (pulse * 0.05);
                final innerScale = 1 + (((1 - pulse) * 0.05));

                return SizedBox(
                  height: 250,
                  width: 250,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Transform.scale(
                        scale: outerScale,
                        child: Container(
                          height: 250,
                          width: 250,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: serenityBlue.withValues(
                              alpha: isDark ? 0.12 : 0.22,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: serenityBlue.withValues(
                                  alpha: isDark ? 0.14 : 0.22,
                                ),
                                blurRadius: 72,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Transform.scale(
                        scale: innerScale,
                        child: Container(
                          height: 194,
                          width: 194,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: primary.withValues(alpha: isDark ? 0.16 : 0.1),
                            boxShadow: [
                              BoxShadow(
                                color: primary.withValues(alpha: 0.12),
                                blurRadius: 56,
                                spreadRadius: 8,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: 182,
                        width: 182,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: isDark
                                ? const [
                                    Color(0xFF32485B),
                                    Color(0xFF1E2F3D),
                                    Color(0xFF162230),
                                  ]
                                : const [
                                    Color(0xFFB9CEDC),
                                    Color(0xFFE7EEE1),
                                    Colors.white,
                                  ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: isDark
                                  ? const Color(0x33000000)
                                  : const Color(0x240F172A),
                              blurRadius: 36,
                              offset: const Offset(0, 18),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              RotationTransition(
                                turns: _rotationController,
                                child: CustomPaint(
                                  size: const Size.square(182),
                                  painter: _FamilyBlobPainter(
                                    color: primary.withValues(alpha: 0.4),
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.waves_rounded,
                                size: 56,
                                color: primary.withValues(alpha: 0.82),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 6),
            Text(
              'Good morning.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 34,
                height: 1.12,
                fontWeight: FontWeight.w700,
                fontStyle: FontStyle.italic,
                color: textDark,
              ),
            ),
            const SizedBox(height: 12),
            _FamilyAgentStatePill(
              isListening: _isListening,
              isThinking: _isSendingToGemini,
              isSpeaking: _isSpeaking,
              primary: primary,
              isDark: isDark,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 292,
              child: Column(
                children: [
                  Text(
                    _questionText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 21,
                      height: 1.45,
                      fontWeight: FontWeight.w600,
                      color: textMuted,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _FamilyVoiceReplyControl(
                    isSpeaking: _isSpeaking,
                    canReplay: _spokenReply.trim().isNotEmpty,
                    onTap: () {
                      if (_spokenReply.trim().isEmpty) {
                        return;
                      }
                      _speakReply(_spokenReply);
                    },
                    primary: primary,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 312,
              child: Text(
                _statusText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                  color: textMuted,
                ),
              ),
            ),
            if (_recognizedText.trim().isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0x22162230)
                      : Colors.white.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: cardBorder),
                ),
                child: Text(
                  '"${_recognizedText.trim()}"',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    color: textDark,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 28),
            for (var index = 0; index < _responseOptions.length; index++) ...[
              _FamilyResponseCard(
                label: _responseOptions[index].label,
                icon: _responseOptions[index].icon,
                borderColor: cardBorder,
                shadowColor: cardShadow,
                onTap: () => _submitUserInput(
                  _responseOptions[index].label,
                  source: 'tap',
                ),
              ),
              if (index != _responseOptions.length - 1)
                const SizedBox(height: 14),
            ],
            const SizedBox(height: 28),
          ],
        ),
        Positioned(
          right: -12,
          bottom: 12,
          child: _FamilyAnimatedMicButton(
            color: primary,
            isListening: _isListening,
            isBusy: _isSendingToGemini,
            onTap: _toggleListening,
          ),
        ),
      ],
    );
  }
}

class _FamilyVoiceReplyControl extends StatelessWidget {
  const _FamilyVoiceReplyControl({
    required this.isSpeaking,
    required this.canReplay,
    required this.onTap,
    required this.primary,
    required this.isDark,
  });

  final bool isSpeaking;
  final bool canReplay;
  final VoidCallback onTap;
  final Color primary;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final background = isDark
        ? const Color(0xFF162230).withValues(alpha: 0.82)
        : Colors.white.withValues(alpha: 0.78);
    final border = isDark
        ? const Color(0xFF314256)
        : const Color(0xFFDCE7D7);
    final labelColor = canReplay
        ? primary
        : (isDark ? const Color(0xFF7F93AA) : const Color(0xFF94A3B8));

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: canReplay ? 1 : 0.7,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: canReplay ? onTap : null,
          borderRadius: BorderRadius.circular(999),
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.14 : 0.05),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isSpeaking ? Icons.volume_up_rounded : Icons.play_circle_rounded,
                  size: 18,
                  color: labelColor,
                ),
                const SizedBox(width: 8),
                Text(
                  isSpeaking ? 'Speaking reply' : 'Play Gemini reply',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: labelColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FamilyAgentStatePill extends StatelessWidget {
  const _FamilyAgentStatePill({
    required this.isListening,
    required this.isThinking,
    required this.isSpeaking,
    required this.primary,
    required this.isDark,
  });

  final bool isListening;
  final bool isThinking;
  final bool isSpeaking;
  final Color primary;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    String label = 'Ready for family';
    IconData icon = Icons.waving_hand_rounded;

    if (isListening) {
      label = 'Listening live';
      icon = Icons.graphic_eq_rounded;
    } else if (isThinking) {
      label = 'Thinking';
      icon = Icons.auto_awesome_rounded;
    } else if (isSpeaking) {
      label = 'Speaking';
      icon = Icons.volume_up_rounded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: (isDark ? const Color(0xFF162230) : Colors.white).withValues(
          alpha: isDark ? 0.82 : 0.8,
        ),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: primary.withValues(alpha: 0.18)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: primary),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FamilyAnimatedMicButton extends StatefulWidget {
  const _FamilyAnimatedMicButton({
    required this.color,
    required this.onTap,
    required this.isListening,
    required this.isBusy,
  });

  final Color color;
  final VoidCallback onTap;
  final bool isListening;
  final bool isBusy;

  @override
  State<_FamilyAnimatedMicButton> createState() =>
      _FamilyAnimatedMicButtonState();
}

class _FamilyAnimatedMicButtonState extends State<_FamilyAnimatedMicButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _progress(double offset) => (_controller.value + offset) % 1;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final pulse = Curves.easeInOutSine.transform(
          (math.sin(_controller.value * math.pi * 2) + 1) / 2,
        );
        final iconLift = 3 - (pulse * 6);
        final buttonScale = 0.98 + (pulse * 0.05);
        final iconScale = 0.96 + (pulse * 0.09);

        return SizedBox(
          height: 112,
          width: 112,
          child: Stack(
            alignment: Alignment.center,
            children: [
              _FamilyPulseRing(progress: _progress(0), color: widget.color),
              _FamilyPulseRing(progress: _progress(0.5), color: widget.color),
              Transform.scale(
                scale: 0.92 + (pulse * 0.16),
                child: Container(
                  height: 108,
                  width: 108,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        widget.color.withValues(alpha: 0.16 + (pulse * 0.08)),
                        widget.color.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
              CustomPaint(
                size: const Size.square(104),
                painter: _FamilyMicOrbitPainter(
                  progress: _controller.value,
                  color: widget.color,
                ),
              ),
              Transform.translate(
                offset: Offset(0, iconLift),
                child: Transform.scale(
                  scale: buttonScale,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: widget.onTap,
                      customBorder: const CircleBorder(),
                      child: Ink(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              widget.color.withValues(alpha: 0.92),
                              widget.color,
                            ],
                          ),
                          border: Border.all(
                            color: Colors.white.withValues(
                              alpha: 0.18 + (pulse * 0.1),
                            ),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: widget.color.withValues(
                                alpha: 0.22 + (pulse * 0.14),
                              ),
                              blurRadius: 28 + (pulse * 12),
                              spreadRadius: pulse * 1.5,
                              offset: Offset(0, 14 - (pulse * 4)),
                            ),
                          ],
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Positioned(
                              top: 13 - (pulse * 2),
                              right: 14 + (pulse * 3),
                              child: Container(
                                height: 20,
                                width: 20,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      Colors.white.withValues(
                                        alpha: 0.5 + (pulse * 0.14),
                                      ),
                                      Colors.white.withValues(alpha: 0),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              height: 66,
                              width: 66,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withValues(
                                    alpha: 0.18 + (pulse * 0.12),
                                  ),
                                ),
                                gradient: RadialGradient(
                                  colors: [
                                    Colors.white.withValues(
                                      alpha: 0.08 + (pulse * 0.06),
                                    ),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                            Transform.scale(
                              scale: iconScale,
                              child: Icon(
                                widget.isBusy
                                    ? Icons.hourglass_top_rounded
                                    : widget.isListening
                                    ? Icons.mic_rounded
                                    : Icons.mic_none_rounded,
                                size: 38,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FamilyPulseRing extends StatelessWidget {
  const _FamilyPulseRing({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final eased = Curves.easeOutQuart.transform(progress);
    final scale = 0.78 + (eased * 0.8);
    final opacity = (1 - eased) * 0.22;

    return IgnorePointer(
      child: Transform.scale(
        scale: scale,
        child: Container(
          height: 86,
          width: 86,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: color.withValues(alpha: opacity),
              width: 10 - (eased * 5),
            ),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: opacity * 0.35),
                blurRadius: 18 + (eased * 18),
                spreadRadius: eased * 1.5,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FamilyMicOrbitPainter extends CustomPainter {
  const _FamilyMicOrbitPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.width / 2) - 8;
    final basePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = color.withValues(alpha: 0.1);

    canvas.drawCircle(center, radius, basePaint);

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.4
      ..strokeCap = StrokeCap.round
      ..color = Colors.white.withValues(alpha: 0.72);

    final startAngle = (-math.pi / 2) + (progress * math.pi * 2);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      math.pi / 2.9,
      false,
      arcPaint,
    );

    final dotAngle = startAngle + (math.pi / 2.9);
    final dotOffset = Offset(
      center.dx + (math.cos(dotAngle) * radius),
      center.dy + (math.sin(dotAngle) * radius),
    );
    final dotPaint = Paint()..color = Colors.white.withValues(alpha: 0.9);
    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.24)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    canvas.drawCircle(dotOffset, 6, glowPaint);
    canvas.drawCircle(dotOffset, 3.5, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _FamilyMicOrbitPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}

class _FamilyResponseCard extends StatefulWidget {
  const _FamilyResponseCard({
    required this.label,
    required this.icon,
    required this.borderColor,
    required this.shadowColor,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color borderColor;
  final Color shadowColor;
  final VoidCallback onTap;

  @override
  State<_FamilyResponseCard> createState() => _FamilyResponseCardState();
}

class _FamilyResponseCardState extends State<_FamilyResponseCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const primary = Color(0xFF4A6741);
    final cardColor = isDark
        ? (_hovered ? const Color(0xFF1C2836) : const Color(0xFF162230))
        : (_hovered ? const Color(0xFFFFFEFB) : Colors.white);
    final labelColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF334155);
    final iconBackground = isDark
        ? const Color(0xFF1E2B39)
        : const Color(0xFFF4F7F1);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -2.0 : 0.0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: widget.shadowColor,
              blurRadius: _hovered ? 28 : 20,
              offset: Offset(0, _hovered ? 12 : 8),
            ),
          ],
        ),
        child: Material(
          color: cardColor,
          borderRadius: BorderRadius.circular(24),
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(24),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: widget.borderColor),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.label,
                      style: TextStyle(
                        fontSize: 24,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                        color: labelColor,
                      ),
                    ),
                  ),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Icon(widget.icon, size: 28, color: primary),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FamilyOption {
  const _FamilyOption({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class _ConversationTurn {
  const _ConversationTurn({required this.speaker, required this.text});

  final String speaker;
  final String text;
}

class _FamilyBlobPainter extends CustomPainter {
  const _FamilyBlobPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final scaleX = size.width / 200;
    final scaleY = size.height / 200;

    final path = Path()
      ..moveTo(144.7 * scaleX, 23.6 * scaleY)
      ..cubicTo(158.3 * scaleX, 30.8 * scaleY, 170.1 * scaleX, 42.6 * scaleY,
          177.6 * scaleX, 56.7 * scaleY)
      ..cubicTo(185.1 * scaleX, 70.8 * scaleY, 188.4 * scaleX, 87.3 * scaleY,
          186.5 * scaleX, 103.1 * scaleY)
      ..cubicTo(184.7 * scaleX, 118.9 * scaleY, 177.7 * scaleX, 133.9 * scaleY,
          168.0 * scaleX, 146.5 * scaleY)
      ..cubicTo(158.3 * scaleX, 159.1 * scaleY, 145.8 * scaleX, 169.2 * scaleY,
          131.7 * scaleX, 174.8 * scaleY)
      ..cubicTo(117.6 * scaleX, 180.4 * scaleY, 101.8 * scaleX, 181.4 * scaleY,
          85.7 * scaleX, 178.8 * scaleY)
      ..cubicTo(69.7 * scaleX, 176.2 * scaleY, 53.3 * scaleX, 170.0 * scaleY,
          41.2 * scaleX, 158.8 * scaleY)
      ..cubicTo(29.1 * scaleX, 147.7 * scaleY, 21.3 * scaleX, 131.6 * scaleY,
          17.5 * scaleX, 114.6 * scaleY)
      ..cubicTo(13.7 * scaleX, 97.6 * scaleY, 14.0 * scaleX, 79.7 * scaleY,
          21.2 * scaleX, 64.7 * scaleY)
      ..cubicTo(28.4 * scaleX, 49.7 * scaleY, 42.4 * scaleX, 37.6 * scaleY,
          57.4 * scaleX, 31.1 * scaleY)
      ..cubicTo(72.5 * scaleX, 24.6 * scaleY, 88.5 * scaleX, 23.7 * scaleY,
          102.4 * scaleX, 19.6 * scaleY)
      ..cubicTo(116.3 * scaleX, 15.5 * scaleY, 131.1 * scaleX, 16.4 * scaleY,
          144.7 * scaleX, 23.6 * scaleY)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _FamilyBlobPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

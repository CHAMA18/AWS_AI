import 'dart:math' as math;

import 'package:flutter/material.dart';

class GeminiAssistantLauncher extends StatefulWidget {
  const GeminiAssistantLauncher({
    super.key,
    required this.onTap,
    this.color = const Color(0xFF4A6741),
    this.label = 'Open Gemini',
  });

  final VoidCallback onTap;
  final Color color;
  final String label;

  @override
  State<GeminiAssistantLauncher> createState() =>
      _GeminiAssistantLauncherState();
}

class _GeminiAssistantLauncherState extends State<GeminiAssistantLauncher>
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final pulse = Curves.easeInOutSine.transform(
          (math.sin(_controller.value * math.pi * 2) + 1) / 2,
        );
        final iconLift = 3 - (pulse * 6);
        final buttonScale = 0.98 + (pulse * 0.05);
        final iconScale = 0.96 + (pulse * 0.09);

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: (isDark ? const Color(0xFF162230) : Colors.white)
                    .withValues(alpha: isDark ? 0.9 : 0.88),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: widget.color.withValues(alpha: 0.16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.16 : 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_awesome_rounded, size: 16, color: widget.color),
                  const SizedBox(width: 8),
                  Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: widget.color,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 112,
              width: 112,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  _LauncherPulseRing(progress: _progress(0), color: widget.color),
                  _LauncherPulseRing(
                    progress: _progress(0.5),
                    color: widget.color,
                  ),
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
                    painter: _LauncherOrbitPainter(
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
                                  child: const Icon(
                                    Icons.mic_rounded,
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
            ),
          ],
        );
      },
    );
  }
}

class _LauncherPulseRing extends StatelessWidget {
  const _LauncherPulseRing({required this.progress, required this.color});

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

class _LauncherOrbitPainter extends CustomPainter {
  const _LauncherOrbitPainter({required this.progress, required this.color});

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
  bool shouldRepaint(covariant _LauncherOrbitPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}

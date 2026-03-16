import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import '../navigation/post_login_navigation.dart';
import '../widgets/gemini_assistant_launcher.dart';
import '../widgets/post_login_bottom_nav.dart';
import '../widgets/presence_sidebar.dart';

class HealthOverviewScreen extends StatefulWidget {
  const HealthOverviewScreen({super.key});

  @override
  State<HealthOverviewScreen> createState() => _HealthOverviewScreenState();
}

class _HealthOverviewScreenState extends State<HealthOverviewScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFF9F7F2);
    final shellBorder = isDark
        ? const Color(0xFF2B394A)
        : const Color(0xFFF2EFE9);
    final shellGradientStart = isDark
        ? const Color(0xFF18222D)
        : const Color(0xFFFDFCFB);
    final shellGradientEnd = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFF9F7F2);
    final shellShadow = isDark
        ? const Color(0x33000000)
        : const Color(0x220F172A);
    final headingColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF1F2937);
    final mutedColor = isDark
        ? const Color(0xFF7F93AA)
        : const Color(0xFF94A3B8);
    final navIconColor = isDark
        ? const Color(0xFF9FB0C4)
        : const Color(0xFF64748B);

    return Scaffold(
      backgroundColor: background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final shellWidth = constraints.maxWidth > 430
              ? 430.0
              : constraints.maxWidth;

          return Center(
            child: Container(
              width: shellWidth,
              height: constraints.maxHeight,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.92, -1.0),
                  radius: 1.35,
                  colors: [shellGradientStart, shellGradientEnd],
                ),
                border: Border.symmetric(
                  vertical: BorderSide(color: shellBorder),
                ),
                boxShadow: [
                  BoxShadow(
                    color: shellShadow,
                    blurRadius: 32,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: SafeArea(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                            child: Row(
                              children: [
                                PresenceSidebarMenuButton(
                                  onTap: () {
                                    showPresenceSidebar(
                                      context,
                                      activeTab: PostLoginTab.health,
                                      onHomeTap: () => navigateToPostLoginTab(
                                        context,
                                        PostLoginTab.home,
                                      ),
                                      onHealthTap: () => navigateToPostLoginTab(
                                        context,
                                        PostLoginTab.health,
                                      ),
                                      onMemoryTap: () => navigateToPostLoginTab(
                                        context,
                                        PostLoginTab.memory,
                                      ),
                                      onFamilyTap: () => navigateToPostLoginTab(
                                        context,
                                        PostLoginTab.family,
                                      ),
                                    );
                                  },
                                  iconColor: navIconColor,
                                  iconSize: 34,
                                ),
                                Expanded(
                                  child: Text(
                                    "Eleanor's Health",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FontStyle.italic,
                                      color: headingColor,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: _GlassIconButton(
                                    icon: Icons.calendar_today_outlined,
                                    iconColor: const Color(0xFF8BA88E),
                                    onTap: () {},
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(
                                24,
                                18,
                                24,
                                130,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Center(child: _WellnessScore()),
                                  const SizedBox(height: 28),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    child: Text(
                                      'AI HEALTH INSIGHTS',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1.6,
                                        color: mutedColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  const _KneePainCard(),
                                  const SizedBox(height: 18),
                                  const _MedicationStatusCard(),
                                  const SizedBox(height: 18),
                                  AnimatedBuilder(
                                    animation: _pulseController,
                                    builder: (context, child) {
                                      return _SafetyStatusCard(
                                        pulse: _pulseController.value,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 8,
                    bottom: 86,
                    child: GeminiAssistantLauncher(
                      color: const Color(0xFF8BA88E),
                      label: 'Open Gemini',
                      onTap: () =>
                          navigateToPostLoginTab(context, PostLoginTab.home),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: PostLoginBottomNav(
                      activeTab: PostLoginTab.health,
                      activeColor: const Color(0xFF8BA88E),
                      onHomeTap: () =>
                          navigateToPostLoginTab(context, PostLoginTab.home),
                      onMemoryTap: () =>
                          navigateToPostLoginTab(context, PostLoginTab.memory),
                      onFamilyTap: () =>
                          navigateToPostLoginTab(context, PostLoginTab.family),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Ink(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark
                ? const Color(0xCC1D2936)
                : Colors.white.withValues(alpha: 0.45),
            border: Border.all(
              color: isDark
                  ? const Color(0xFF2A394A)
                  : Colors.white.withValues(alpha: 0.6),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? const Color(0x22000000)
                    : const Color(0x120F172A),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, size: 20, color: iconColor),
        ),
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xAA1A2634)
                : Colors.white.withValues(alpha: 0.42),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDark
                  ? const Color(0xFF2A394A)
                  : Colors.white.withValues(alpha: 0.6),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? const Color(0x22000000)
                    : const Color(0x0A0F172A),
                blurRadius: 18,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _WellnessScore extends StatelessWidget {
  const _WellnessScore();

  @override
  Widget build(BuildContext context) {
    const score = 84;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF1F2937);
    final mutedColor = isDark
        ? const Color(0xFF7F93AA)
        : const Color(0xFF94A3B8);

    return Column(
      children: [
        SizedBox(
          height: 280,
          width: 280,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 250,
                width: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF8BA88E).withValues(alpha: 0.05),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF8BA88E).withValues(alpha: 0.16),
                      blurRadius: 56,
                      spreadRadius: 8,
                    ),
                  ],
                ),
              ),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: score / 100),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) {
                  return CustomPaint(
                    size: const Size.square(256),
                    painter: _ScoreRingPainter(progress: value, isDark: isDark),
                  );
                },
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$score',
                    style: TextStyle(
                      fontSize: 68,
                      height: 1,
                      fontWeight: FontWeight.w500,
                      color: titleColor,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'EXCELLENT',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2.4,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFF8BA88E),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'DAILY WELLNESS SCORE',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.9,
            color: mutedColor,
          ),
        ),
      ],
    );
  }
}

class _KneePainCard extends StatelessWidget {
  const _KneePainCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const barHeights = [0.85, 0.75, 0.60, 0.50, 0.35, 0.25, 0.15];
    const barColors = [
      Color(0x80CBD5E1),
      Color(0x80CBD5E1),
      Color(0x66C5D3C7),
      Color(0x99C5D3C7),
      Color(0x668BA88E),
      Color(0x998BA88E),
      Color(0xFF8BA88E),
    ];
    const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Today'];

    return _GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Knee Pain Frequency',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: isDark
                            ? const Color(0xFFF1F5FB)
                            : const Color(0xFF1F2937),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'IMPROVING TREND',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: Color(0xFF8BA88E),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF8BA88E).withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.auto_graph_rounded,
                  size: 22,
                  color: Color(0xFF8BA88E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          SizedBox(
            height: 108,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(barHeights.length, (index) {
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: index == barHeights.length - 1 ? 0 : 8,
                    ),
                    child: Container(
                      height: 108 * barHeights[index],
                      decoration: BoxDecoration(
                        color: barColors[index],
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(10),
                        ),
                        boxShadow: index == barHeights.length - 1
                            ? [
                                BoxShadow(
                                  color: const Color(
                                    0xFF8BA88E,
                                  ).withValues(alpha: 0.22),
                                  blurRadius: 12,
                                  offset: const Offset(0, -4),
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(labels.length, (index) {
              final active = index == labels.length - 1;
              return Text(
                labels[index],
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.4,
                  color: active
                      ? const Color(0xFF8BA88E)
                      : isDark
                      ? const Color(0xFF7F93AA)
                      : const Color(0xFF94A3B8),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _MedicationStatusCard extends StatelessWidget {
  const _MedicationStatusCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return _GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Medication Status',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? const Color(0xFFF1F5FB)
                        : const Color(0xFF1F2937),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF8BA88E).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  '2 REMAINING',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                    color: Color(0xFF8BA88E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              Expanded(child: _MedicationSlot(label: 'Morning', active: true)),
              SizedBox(width: 14),
              Expanded(child: _MedicationSlot(label: 'Lunch')),
              SizedBox(width: 14),
              Expanded(child: _MedicationSlot(label: 'Evening')),
            ],
          ),
        ],
      ),
    );
  }
}

class _MedicationSlot extends StatelessWidget {
  const _MedicationSlot({required this.label, this.active = false});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFF8BA88E).withValues(alpha: 0.12)
                  : (isDark ? const Color(0xFF1A2634) : Colors.white)
                        .withValues(alpha: isDark ? 0.9 : 0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: active
                    ? const Color(0xFF8BA88E).withValues(alpha: 0.24)
                    : isDark
                    ? const Color(0xFF2A394A)
                    : Colors.white.withValues(alpha: 0.42),
              ),
            ),
            child: Icon(
              Icons.medication_liquid_rounded,
              size: 34,
              color: active ? const Color(0xFF8BA88E) : const Color(0xFFCBD5E1),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
            color: active
                ? (isDark ? const Color(0xFFF1F5FB) : const Color(0xFF334155))
                : (isDark ? const Color(0xFF7F93AA) : const Color(0xFF94A3B8)),
          ),
        ),
      ],
    );
  }
}

class _SafetyStatusCard extends StatelessWidget {
  const _SafetyStatusCard({required this.pulse});

  final double pulse;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ringScale = 1 + (pulse * 0.7);
    final ringOpacity = (1 - pulse) * 0.24;

    return _GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF8BA88E).withValues(alpha: 0.06),
                    border: Border.all(
                      color: const Color(0xFF8BA88E).withValues(alpha: 0.12),
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Transform.scale(
                        scale: ringScale,
                        child: Container(
                          height: 16,
                          width: 16,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(
                              0xFF8BA88E,
                            ).withValues(alpha: ringOpacity),
                          ),
                        ),
                      ),
                      Container(
                        height: 8,
                        width: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF8BA88E),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFF8BA88E,
                              ).withValues(alpha: 0.5),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Safety Status',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? const Color(0xFFF1F5FB)
                              : const Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Environment Secure',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? const Color(0xFF7F93AA)
                              : const Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF8BA88E).withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: const Color(0xFF8BA88E).withValues(alpha: 0.3),
              ),
            ),
            child: const Text(
              'NORMAL',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.4,
                color: Color(0xFF8BA88E),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreRingPainter extends CustomPainter {
  const _ScoreRingPainter({required this.progress, required this.isDark});

  final double progress;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    const strokeBackground = 1.5;
    const strokeProgress = 6.0;
    final radius = (size.width / 2) - 20;

    final backgroundPaint = Paint()
      ..color = (isDark ? const Color(0xFF2A394A) : Colors.white).withValues(
        alpha: isDark ? 0.8 : 0.52,
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeBackground;

    final glowPaint = Paint()
      ..color = const Color(0xFF8BA88E).withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    final progressPaint = Paint()
      ..color = const Color(0xFF8BA88E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeProgress
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    final rect = Rect.fromCircle(center: center, radius: radius);
    final sweep = (math.pi * 2) * progress;
    const start = -math.pi / 2;
    canvas.drawArc(rect, start, sweep, false, glowPaint);
    canvas.drawArc(rect, start, sweep, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant _ScoreRingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.isDark != isDark;
  }
}

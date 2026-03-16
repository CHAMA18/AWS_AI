import 'dart:ui';

import 'package:flutter/material.dart';

import '../navigation/post_login_navigation.dart';
import '../navigation/presence_page_route.dart';
import '../widgets/presence_sidebar.dart';
import '../widgets/post_login_bottom_nav.dart';
import 'family_memories_screen.dart';
import 'family_messages_screen.dart';
import 'video_call_screen.dart';

class FamilyHealthAnalyticsScreen extends StatelessWidget {
  const FamilyHealthAnalyticsScreen({super.key});

  void _openMemories(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PresencePageRoute<void>(
        child: const FamilyMemoriesScreen(),
      ),
    );
  }

  void _openMessages(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PresencePageRoute<void>(
        child: const FamilyMessagesScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFFBF9F6);
    final titleColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF2C332F);
    final bodyColor = isDark
        ? const Color(0xFF93A3B3)
        : const Color(0xFF5A6B74);
    const sageDark = Color(0xFF42554A);
    const sage = Color(0xFF849A8A);
    const sageLight = Color(0xFFE2E8E4);
    const coral = Color(0xFFDE8B7B);
    const mutedBlue = Color(0xFF789BAb);
    const teal = Color(0xFF639D95);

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
                color: background,
                border: Border.symmetric(
                  vertical: BorderSide(
                    color: isDark
                        ? const Color(0xFF2B394A)
                        : sage.withValues(alpha: 0.12),
                  ),
                ),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: SafeArea(
                      child: Column(
                        children: [
                          ClipRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
                                decoration: BoxDecoration(
                                  color: background.withValues(alpha: 0.9),
                                  border: Border(
                                    bottom: BorderSide(
                                      color: sage.withValues(alpha: 0.18),
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    _HeaderIconButton(
                                      icon: Icons.arrow_back_rounded,
                                      iconColor: sageDark,
                                      onTap: () => Navigator.of(context).pop(),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Health Analytics',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w700,
                                          color: titleColor,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 48),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(20, 20, 20, 206),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Cognitive Wellness',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: titleColor,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(24),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(24),
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: isDark
                                            ? const [
                                                Color(0xFF1E2A37),
                                                Color(0xFF18222D),
                                              ]
                                            : const [Colors.white, sageLight],
                                      ),
                                      border: Border.all(
                                        color: sage.withValues(alpha: 0.16),
                                      ),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x0D0F172A),
                                          blurRadius: 18,
                                          offset: Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Text(
                                          '85%',
                                          style: TextStyle(
                                            fontSize: 54,
                                            fontWeight: FontWeight.w800,
                                            color: sageDark,
                                          ),
                                        ),
                                        Text(
                                          'Overall Score',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 1.6,
                                            color: sageDark.withValues(alpha: 0.72),
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withValues(alpha: 0.66),
                                            borderRadius: BorderRadius.circular(999),
                                            border: Border.all(
                                              color: Colors.white.withValues(alpha: 0.88),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.trending_up_rounded,
                                                size: 15,
                                                color: sageDark,
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                'Stable & Improving',
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                  color: sageDark,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Row(
                                          children: const [
                                            Expanded(
                                              child: _StatTile(
                                                title: 'Excellent',
                                                subtitle: 'Memory',
                                              ),
                                            ),
                                            SizedBox(width: 12),
                                            Expanded(
                                              child: _StatTile(
                                                title: 'Good',
                                                subtitle: 'Attention',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Mood Journey',
                                          style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.w700,
                                            color: titleColor,
                                          ),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {},
                                        style: TextButton.styleFrom(
                                          foregroundColor: sageDark,
                                          padding: EdgeInsets.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              'Last 7 Days',
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            SizedBox(width: 2),
                                            Icon(Icons.expand_more_rounded, size: 16),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.55),
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(
                                        color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.88),
                                      ),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x0D0F172A),
                                          blurRadius: 16,
                                          offset: Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Current Mood Score',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w600,
                                                      color: bodyColor,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Text(
                                                        '78',
                                                        style: TextStyle(
                                                          fontSize: 44,
                                                          fontWeight: FontWeight.w800,
                                                          color: titleColor,
                                                          height: 1,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 10),
                                                      Container(
                                                        padding: const EdgeInsets.symmetric(
                                                          horizontal: 8,
                                                          vertical: 4,
                                                        ),
                                                        decoration: BoxDecoration(
                                                          color: Colors.white
                                                              .withValues(alpha: 0.74),
                                                          borderRadius:
                                                              BorderRadius.circular(999),
                                                          border: Border.all(
                                                            color: Colors.white
                                                                .withValues(alpha: 0.9),
                                                          ),
                                                        ),
                                                        child: Row(
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: const [
                                                            Icon(
                                                              Icons.arrow_upward_rounded,
                                                              size: 12,
                                                              color: sageDark,
                                                            ),
                                                            SizedBox(width: 2),
                                                            Text(
                                                              '5%',
                                                              style: TextStyle(
                                                                fontSize: 11,
                                                                fontWeight: FontWeight.w800,
                                                                color: sageDark,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              height: 42,
                                              width: 42,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: sageLight,
                                              ),
                                              child: const Icon(
                                                Icons.sentiment_satisfied_rounded,
                                                color: sageDark,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 22),
                                        const _MoodChart(),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  Text(
                                    'Activity & Engagement',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: titleColor,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  const Row(
                                    children: [
                                      Expanded(
                                        child: _ProgressTile(
                                          percentage: 75,
                                          label: 'Social',
                                          color: sage,
                                          icon: Icons.group_rounded,
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: _ProgressTile(
                                          percentage: 90,
                                          label: 'Mental',
                                          color: mutedBlue,
                                          icon: Icons.psychology_rounded,
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: _ProgressTile(
                                          percentage: 45,
                                          label: 'App Use',
                                          color: teal,
                                          icon: Icons.touch_app_rounded,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 30),
                                  Text(
                                    'AI Health Insights',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: titleColor,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  const _InsightExpansionTile(
                                    dotColor: coral,
                                    title: 'Irregular Sleep Patterns',
                                    timestamp: '2h ago',
                                    subtitle:
                                        'AI detected interrupted sleep cycles over the last 3 nights.',
                                    expanded: false,
                                  ),
                                  const SizedBox(height: 12),
                                  const _InsightExpansionTile(
                                    dotColor: sageDark,
                                    title: 'Medication Adherence',
                                    timestamp: 'Yesterday',
                                    subtitle:
                                        'Consistent timing for morning routines.',
                                    expanded: true,
                                    detail:
                                        'The AI has analyzed usage patterns and notes a 100% adherence rate to morning medication logs this week. This correlates with the stable mood scores observed in the morning hours.',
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
                    left: 20,
                    right: 20,
                    bottom: 112,
                    child: Container(
                      decoration: const BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x3342554A),
                            blurRadius: 18,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 58),
                          backgroundColor: sageDark,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        icon: const Icon(Icons.picture_as_pdf_rounded),
                        label: const Text(
                          'Export Medical PDF',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 14,
                    child: _FamilyHealthNav(
                      backgroundColor: background.withValues(alpha: 0.92),
                      titleColor: titleColor,
                      onHomeTap: () => Navigator.of(context).pop(),
                      onHealthTap: () {},
                      onMemoriesTap: () => _openMemories(context),
                      onMessagesTap: () => _openMessages(context),
                      onCallTap: () {
                        Navigator.of(context).push(
                          PresencePageRoute<void>(
                            child: const VideoCallScreen(
                              roomName: 'presencekeeper-family-bridge',
                              displayName: 'Margaret Roberts',
                            ),
                          ),
                        );
                      },
                      onSettingsTap: () {
                        showPresenceSidebar(
                          context,
                          activeTab: PostLoginTab.family,
                          onHomeTap: () =>
                              navigateToPostLoginTab(context, PostLoginTab.home),
                          onHealthTap: () {},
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

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          height: 48,
          width: 48,
          child: Icon(icon, size: 28, color: iconColor),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.58),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.9)),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2C332F),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: Color(0xA642554A),
            ),
          ),
        ],
      ),
    );
  }
}

class _MoodChart extends StatelessWidget {
  const _MoodChart();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 170,
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _MoodChartPainter(),
                ),
              ),
              const Positioned(
                top: 24,
                left: 26,
                child: _ChartPoint(
                  note: 'Slept well, reported feeling energetic.',
                  showTooltip: true,
                ),
              ),
              const Positioned(
                top: 66,
                left: 202,
                child: _ChartPoint(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _DayLabel('M'),
            _DayLabel('T'),
            _DayLabel('W'),
            _DayLabel('T'),
            _DayLabel('F'),
            _DayLabel('S'),
            _DayLabel(
              'S',
              highlighted: true,
            ),
          ],
        ),
      ],
    );
  }
}

class _ChartPoint extends StatelessWidget {
  const _ChartPoint({
    this.note,
    this.showTooltip = false,
  });

  final String? note;
  final bool showTooltip;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showTooltip && note != null)
          Container(
            width: 144,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF2C332F),
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x22000000),
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Note',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFFBF9F6),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Slept well, reported feeling energetic.',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.35,
                    color: Color(0xFFFBF9F6),
                  ),
                ),
              ],
            ),
          ),
        Container(
          height: 16,
          width: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF42554A),
            border: Border.all(color: Color(0xFFFBF9F6), width: 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x22000000),
                blurRadius: 6,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DayLabel extends StatelessWidget {
  const _DayLabel(this.label, {this.highlighted = false});

  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        color: highlighted
            ? const Color(0xFF42554A)
            : const Color(0x99639D95),
      ),
    );
  }
}

class _MoodChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = const Color(0xFF849A8A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0x40849A8A),
          Color(0x00849A8A),
        ],
      ).createShader(Offset.zero & size);

    final points = [
      Offset(0, 109),
      Offset(size.width * 0.08, 21),
      Offset(size.width * 0.15, 41),
      Offset(size.width * 0.23, 93),
      Offset(size.width * 0.31, 33),
      Offset(size.width * 0.38, 101),
      Offset(size.width * 0.46, 61),
      Offset(size.width * 0.54, 45),
      Offset(size.width * 0.62, 121),
      Offset(size.width * 0.69, 149),
      Offset(size.width * 0.77, 1),
      Offset(size.width * 0.85, 81),
      Offset(size.width * 0.92, 129),
      Offset(size.width, 25),
    ];

    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i += 1) {
      linePath.lineTo(points[i].dx, points[i].dy);
    }

    final fillPath = Path.from(linePath)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(linePath, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ProgressTile extends StatelessWidget {
  const _ProgressTile({
    required this.percentage,
    required this.label,
    required this.color,
    required this.icon,
  });

  final int percentage;
  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.88)),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 68,
            width: 68,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: 1,
                  strokeWidth: 4,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFFE2E8E4),
                  ),
                ),
                CircularProgressIndicator(
                  value: percentage / 100,
                  strokeWidth: 4,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
                Icon(icon, color: color, size: 24),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '$percentage%',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: Color(0xFF2C332F),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xA642554A),
            ),
          ),
        ],
      ),
    );
  }
}

class _InsightExpansionTile extends StatelessWidget {
  const _InsightExpansionTile({
    required this.dotColor,
    required this.title,
    required this.timestamp,
    required this.subtitle,
    required this.expanded,
    this.detail,
  });

  final Color dotColor;
  final String title;
  final String timestamp;
  final String subtitle;
  final bool expanded;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: expanded ? 0.62 : 0.48),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.86)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D0F172A),
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 7),
                  height: 8,
                  width: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: dotColor,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2C332F),
                              ),
                            ),
                          ),
                          Text(
                            timestamp,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xA642554A),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.4,
                          color: Color(0xC242554A),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  expanded
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  color: const Color(0x9942554A),
                ),
              ],
            ),
          ),
          if (expanded && detail != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Divider(color: const Color(0x1A42554A)),
                  const SizedBox(height: 12),
                  Text(
                    detail!,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.55,
                      color: Color(0xFF2C332F),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 46),
                        backgroundColor: Colors.white.withValues(alpha: 0.78),
                        foregroundColor: const Color(0xFF42554A),
                        side: BorderSide(
                          color: const Color(0xFF849A8A).withValues(alpha: 0.24),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.share_rounded, size: 18),
                      label: const Text(
                        'Share with Doctor',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _FamilyHealthNav extends StatelessWidget {
  const _FamilyHealthNav({
    required this.backgroundColor,
    required this.titleColor,
    required this.onHomeTap,
    required this.onHealthTap,
    required this.onMemoriesTap,
    required this.onMessagesTap,
    required this.onCallTap,
    required this.onSettingsTap,
  });

  final Color backgroundColor;
  final Color titleColor;
  final VoidCallback onHomeTap;
  final VoidCallback onHealthTap;
  final VoidCallback onMemoriesTap;
  final VoidCallback onMessagesTap;
  final VoidCallback onCallTap;
  final VoidCallback onSettingsTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: const EdgeInsets.fromLTRB(8, 12, 8, 16),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white.withValues(alpha: 0.6)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x140F172A),
                blurRadius: 20,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: _HealthNavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  active: false,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onHomeTap,
                ),
              ),
              Expanded(
                child: _HealthNavItem(
                  icon: Icons.monitor_heart_outlined,
                  label: 'Health',
                  active: true,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onHealthTap,
                ),
              ),
              Expanded(
                child: _HealthNavItem(
                  icon: Icons.photo_library_outlined,
                  label: 'Memories',
                  active: false,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onMemoriesTap,
                ),
              ),
              Expanded(
                child: _HealthNavItem(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: 'Messages',
                  active: false,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onMessagesTap,
                ),
              ),
              Expanded(
                child: _HealthNavItem(
                  icon: Icons.call_outlined,
                  label: 'Call',
                  active: false,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onCallTap,
                ),
              ),
              Expanded(
                child: _HealthNavItem(
                  icon: Icons.settings_outlined,
                  label: 'Settings',
                  active: false,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onSettingsTap,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HealthNavItem extends StatelessWidget {
  const _HealthNavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? activeColor : inactiveColor;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 24, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

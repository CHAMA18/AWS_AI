import 'dart:ui';

import 'package:flutter/material.dart';

import '../navigation/presence_page_route.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static void open(BuildContext context) {
    Navigator.of(context).push(
      PresencePageRoute<void>(child: const NotificationsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFF7F5F0);
    final shellBorder = isDark
        ? const Color(0xFF2B394A)
        : const Color(0xFFF0ECE4);
    final titleColor = isDark
        ? const Color(0xFFF2F6FC)
        : const Color(0xFF1C2736);
    final bodyColor = isDark
        ? const Color(0xFF97A8BA)
        : const Color(0xFF6A7B8E);
    const sage = Color(0xFF597A56);
    final softSage = isDark ? const Color(0xFF223141) : const Color(0xFFE9EFE4);
    final cardColor = isDark ? const Color(0xFF162230) : Colors.white;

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
                  vertical: BorderSide(color: shellBorder),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -80,
                    right: -60,
                    child: _AuraGlow(
                      size: 220,
                      color: sage.withValues(alpha: isDark ? 0.12 : 0.08),
                    ),
                  ),
                  Positioned(
                    left: -40,
                    bottom: 110,
                    child: _AuraGlow(
                      size: 180,
                      color: const Color(0xFFCFDDD0).withValues(
                        alpha: isDark ? 0.08 : 0.3,
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                          child: Row(
                            children: [
                              _NotificationTopButton(
                                icon: Icons.arrow_back_rounded,
                                iconColor: sage,
                                onTap: () => Navigator.of(context).pop(),
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      'Notifications',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w700,
                                        fontStyle: FontStyle.italic,
                                        color: titleColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Care updates, family moments, and gentle reminders',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: bodyColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _NotificationTopButton(
                                icon: Icons.done_all_rounded,
                                iconColor: sage,
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(24, 22, 24, 30),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _HeroNotificationCard(
                                  isDark: isDark,
                                  titleColor: titleColor,
                                  bodyColor: bodyColor,
                                  sage: sage,
                                ),
                                const SizedBox(height: 20),
                                _SectionLabel(
                                  label: 'Priority Today',
                                  actionLabel: 'See archive',
                                  actionColor: sage,
                                  labelColor: bodyColor,
                                ),
                                const SizedBox(height: 14),
                                _NotificationTile(
                                  category: 'Health Nudge',
                                  title: 'Medication reminder is due in 20 minutes.',
                                  detail:
                                      'PresenceKeeper can guide Eleanor through the routine with a calm spoken cue.',
                                  icon: Icons.medication_liquid_rounded,
                                  accent: const Color(0xFF5E8D69),
                                  badge: 'Now',
                                  background: cardColor,
                                  bodyColor: bodyColor,
                                  titleColor: titleColor,
                                  borderColor: softSage,
                                ),
                                const SizedBox(height: 14),
                                _NotificationTile(
                                  category: 'Family Bridge',
                                  title: 'Sarah shared a new video from the park.',
                                  detail:
                                      'A fresh memory is ready for Eleanor to view or respond to with voice.',
                                  icon: Icons.play_circle_fill_rounded,
                                  accent: const Color(0xFF2C74E8),
                                  badge: '14m ago',
                                  background: cardColor,
                                  bodyColor: bodyColor,
                                  titleColor: titleColor,
                                  borderColor: softSage,
                                ),
                                const SizedBox(height: 14),
                                _NotificationTile(
                                  category: 'Companion Insight',
                                  title: 'The morning check-in suggested a softer follow-up.',
                                  detail:
                                      'The agent noticed uncertainty and is ready to continue the conversation naturally.',
                                  icon: Icons.auto_awesome_rounded,
                                  accent: sage,
                                  badge: 'AI',
                                  background: cardColor,
                                  bodyColor: bodyColor,
                                  titleColor: titleColor,
                                  borderColor: softSage,
                                ),
                                const SizedBox(height: 24),
                                _SectionLabel(
                                  label: 'Recent Activity',
                                  actionLabel: 'Muted topics',
                                  actionColor: sage,
                                  labelColor: bodyColor,
                                ),
                                const SizedBox(height: 14),
                                _AmbientSummaryCard(
                                  background: cardColor,
                                  borderColor: softSage,
                                  titleColor: titleColor,
                                  bodyColor: bodyColor,
                                  sage: sage,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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

class _NotificationTopButton extends StatelessWidget {
  const _NotificationTopButton({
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
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark ? const Color(0xFF162230) : Colors.white,
            border: Border.all(
              color: isDark ? const Color(0xFF2C3A4B) : const Color(0xFFE8ECE4),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? const Color(0x22000000)
                    : const Color(0x110F172A),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(icon, size: 24, color: iconColor),
        ),
      ),
    );
  }
}

class _HeroNotificationCard extends StatelessWidget {
  const _HeroNotificationCard({
    required this.isDark,
    required this.titleColor,
    required this.bodyColor,
    required this.sage,
  });

  final bool isDark;
  final Color titleColor;
  final Color bodyColor;
  final Color sage;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? const [Color(0xFF1A2736), Color(0xFF162230)]
                  : const [Color(0xFFFFFFFF), Color(0xFFF4F7F1)],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: sage.withValues(alpha: isDark ? 0.18 : 0.14),
            ),
            boxShadow: [
              BoxShadow(
                color: sage.withValues(alpha: isDark ? 0.12 : 0.08),
                blurRadius: 28,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: sage.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Live Summary',
                      style: TextStyle(
                        color: sage,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '3 new',
                    style: TextStyle(
                      color: bodyColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Everything important, without the noise.',
                style: TextStyle(
                  fontSize: 28,
                  height: 1.18,
                  fontWeight: FontWeight.w700,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'PresenceKeeper curates the highest-signal care updates so family, health, and daily support stay aligned.',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: bodyColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({
    required this.label,
    required this.actionLabel,
    required this.actionColor,
    required this.labelColor,
  });

  final String label;
  final String actionLabel;
  final Color actionColor;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.8,
              color: labelColor,
            ),
          ),
        ),
        Text(
          actionLabel,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: actionColor,
          ),
        ),
      ],
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.category,
    required this.title,
    required this.detail,
    required this.icon,
    required this.accent,
    required this.badge,
    required this.background,
    required this.bodyColor,
    required this.titleColor,
    required this.borderColor,
  });

  final String category;
  final String title;
  final String detail;
  final IconData icon;
  final Color accent;
  final String badge;
  final Color background;
  final Color bodyColor;
  final Color titleColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: borderColor.withValues(alpha: 0.7)),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: accent, size: 24),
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
                        category.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                          color: bodyColor,
                        ),
                      ),
                    ),
                    Text(
                      badge,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: accent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.35,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  detail,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.55,
                    color: bodyColor,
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

class _AmbientSummaryCard extends StatelessWidget {
  const _AmbientSummaryCard({
    required this.background,
    required this.borderColor,
    required this.titleColor,
    required this.bodyColor,
    required this.sage,
  });

  final Color background;
  final Color borderColor;
  final Color titleColor;
  final Color bodyColor;
  final Color sage;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: borderColor.withValues(alpha: 0.8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.notifications_active_rounded, color: sage, size: 20),
              const SizedBox(width: 10),
              Text(
                'Ambient Intelligence',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: titleColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'The system is prioritizing family moments first, then care-critical reminders, to reduce overload and keep Eleanor supported.',
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: bodyColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _AuraGlow extends StatelessWidget {
  const _AuraGlow({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color,
              blurRadius: 120,
              spreadRadius: 20,
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:ui';

import 'package:flutter/material.dart';

import '../navigation/post_login_navigation.dart';
import '../navigation/presence_page_route.dart';
import '../widgets/gemini_assistant_launcher.dart';
import '../widgets/presence_sidebar.dart';
import '../widgets/post_login_bottom_nav.dart';
import 'family_gemini_screen.dart';
import 'family_health_analytics_screen.dart';
import 'family_memories_screen.dart';
import 'family_messages_screen.dart';
import 'notifications_screen.dart';
import 'video_call_screen.dart';

class FamilyBridgeScreen extends StatelessWidget {
  const FamilyBridgeScreen({super.key});

  void _openHealthAnalytics(BuildContext context) {
    Navigator.of(context).push(
      PresencePageRoute<void>(
        child: const FamilyHealthAnalyticsScreen(),
      ),
    );
  }

  void _openMessages(BuildContext context) {
    Navigator.of(context).push(
      PresencePageRoute<void>(
        child: const FamilyMessagesScreen(),
      ),
    );
  }

  void _openMemories(BuildContext context) {
    Navigator.of(context).push(
      PresencePageRoute<void>(
        child: const FamilyMemoriesScreen(),
      ),
    );
  }

  void _openGemini(BuildContext context) {
    Navigator.of(context).push(
      PresencePageRoute<void>(
        child: const FamilyGeminiScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFFDFBF7);
    final shellBorder = isDark
        ? const Color(0xFF2B394A)
        : const Color(0xFFF1F0EA);
    final titleColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF2F3630);
    const primary = Color(0xFF6B8E7B);
    const amberSoft = Color(0xFFD99C52);
    const blueMuted = Color(0xFF7895A2);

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
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            isDark
                                ? const Color(0xFF182433)
                                : const Color(0xFFFDFBF7),
                            isDark
                                ? const Color(0xFF111A23)
                                : const Color(0xFFF7F6F0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: SafeArea(
                      child: Column(
                        children: [
                          ClipRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
                                color: background.withValues(alpha: 0.82),
                                child: Row(
                                  children: [
                                    PresenceSidebarMenuButton(
                                      onTap: () {
                                        showPresenceSidebar(
                                          context,
                                          activeTab: PostLoginTab.family,
                                          onHomeTap: () => navigateToPostLoginTab(
                                            context,
                                            PostLoginTab.home,
                                          ),
                                          onHealthTap: () =>
                                              _openHealthAnalytics(context),
                                          onMemoryTap: () => _openMemories(context),
                                          onFamilyTap: () => navigateToPostLoginTab(
                                            context,
                                            PostLoginTab.family,
                                          ),
                                        );
                                      },
                                      iconColor: primary,
                                      icon: Icons.menu_rounded,
                                      size: 48,
                                      iconSize: 30,
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Insights',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                          color: titleColor,
                                        ),
                                      ),
                                    ),
                                    _TopCircleButton(
                                      icon: Icons.notifications_none_rounded,
                                      iconColor: titleColor,
                                      dotColor: amberSoft,
                                      onTap: () => NotificationsScreen.open(context),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(20, 18, 20, 126),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: isDark
                                            ? const [
                                                Color(0xFF213142),
                                                Color(0xFF162230),
                                              ]
                                            : const [
                                                Color(0xFFFDFBF7),
                                                Color(0xFFE8EBE6),
                                              ],
                                      ),
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                        color: Colors.white.withValues(
                                          alpha: isDark ? 0.08 : 0.65,
                                        ),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: isDark
                                              ? const Color(0x22000000)
                                              : const Color(0x120F172A),
                                          blurRadius: 26,
                                          offset: const Offset(0, 14),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Stack(
                                          children: [
                                            Container(
                                              height: 96,
                                              width: 96,
                                              padding: const EdgeInsets.all(3),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: Colors.white,
                                                  width: 3,
                                                ),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: Color(0x180F172A),
                                                    blurRadius: 18,
                                                    offset: Offset(0, 8),
                                                  ),
                                                ],
                                              ),
                                              child: const CircleAvatar(
                                                backgroundImage: NetworkImage(
                                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuCNc8l2F3tZqfC3MKkDu8XPzfzw05Yr9lv8vIJTrrZC13bXyrs3Yi0CQXBOu85JFgEaVYyIv-0IFtlOthPHcxIiFFdRtHxhA1rWKOurAPj4K8D8huj0-sJFlygsazNRDsAsyi_dwUDMKATXrOi4blZVKilIICvO_8xOoBqRaCsQYHdsdbCNNl1PraNHA3XmU8LKNV8W7Tvwc9PiohN9fLNbiJ20DZLZ-BGmRMuHwv0f9ViJQBBptbCooog52_jOtBOp2yWWlaax1q0',
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              right: 4,
                                              bottom: 4,
                                              child: Container(
                                                height: 20,
                                                width: 20,
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFF82B388),
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color: Colors.white,
                                                    width: 3,
                                                  ),
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: Color(0x4482B388),
                                                      blurRadius: 8,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 18),
                                        Text(
                                          'Margaret Roberts',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.w700,
                                            color: titleColor,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          'Good Morning',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: titleColor.withValues(alpha: 0.82),
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withValues(
                                              alpha: isDark ? 0.08 : 0.56,
                                            ),
                                            borderRadius: BorderRadius.circular(999),
                                            border: Border.all(
                                              color: Colors.white.withValues(
                                                alpha: isDark ? 0.12 : 0.8,
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.sync_rounded,
                                                size: 14,
                                                color: isDark
                                                    ? const Color(0xFF96A7B9)
                                                    : const Color(0xFF5D6B78),
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                'Last updated: 10 mins ago',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                  color: isDark
                                                      ? const Color(0xFF96A7B9)
                                                      : const Color(0xFF5D6B78),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 28),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Alerts & Insights',
                                          style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w700,
                                            color: titleColor,
                                          ),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {},
                                        style: TextButton.styleFrom(
                                          foregroundColor: primary,
                                          padding: EdgeInsets.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: const Text(
                                          'View All',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  _InsightCard(
                                    icon: Icons.warning_rounded,
                                    iconTint: amberSoft,
                                    iconBackground: amberSoft.withValues(alpha: 0.16),
                                    title: 'Low Activity Alert',
                                    body:
                                        'Margaret has been less active this morning. Consider a quick check-in.',
                                    isDark: isDark,
                                  ),
                                  const SizedBox(height: 12),
                                  _InsightCard(
                                    icon: Icons.nightlight_round,
                                    iconTint: blueMuted,
                                    iconBackground: blueMuted.withValues(alpha: 0.16),
                                    title: 'Sleep Quality',
                                    body:
                                        'Excellent sleep last night. 8 hours and 15 minutes of restful sleep recorded.',
                                    isDark: isDark,
                                  ),
                                  const SizedBox(height: 30),
                                  Text(
                                    'Quick Actions',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: titleColor,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  GridView.count(
                                    crossAxisCount: 2,
                                    childAspectRatio: 1.06,
                                    mainAxisSpacing: 12,
                                    crossAxisSpacing: 12,
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    children: [
                                      _QuickActionCard(
                                        icon: Icons.videocam_rounded,
                                        label: 'Video Call',
                                        onTap: () {
                                          Navigator.of(context).push(
                                            PresencePageRoute<void>(
                                              child: const VideoCallScreen(
                                                roomName:
                                                    'presencekeeper-family-bridge',
                                                displayName: 'Margaret Roberts',
                                              ),
                                            ),
                                          );
                                        },
                                        isDark: isDark,
                                      ),
                                      _QuickActionCard(
                                        icon: Icons.chat_bubble_outline_rounded,
                                        label: 'Messages',
                                        onTap: () => _openMessages(context),
                                        isDark: isDark,
                                      ),
                                      _QuickActionCard(
                                        icon: Icons.photo_library_outlined,
                                        label: 'Memories',
                                        onTap: () => _openMemories(context),
                                        isDark: isDark,
                                      ),
                                      _QuickActionCard(
                                        icon: Icons.monitor_heart_outlined,
                                        label: 'Health Report',
                                        onTap: () =>
                                            _openHealthAnalytics(context),
                                        isDark: isDark,
                                      ),
                                    ],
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
                      color: const Color(0xFF6B8E7B),
                      label: 'Open Leo',
                      onTap: () => _openGemini(context),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 14,
                    child: _FamilyDashboardNav(
                      backgroundColor: background.withValues(alpha: 0.9),
                      titleColor: titleColor,
                      onHomeTap: () {},
                      onHealthTap: () => _openHealthAnalytics(context),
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
                          onHealthTap: () => _openHealthAnalytics(context),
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

class _TopCircleButton extends StatelessWidget {
  const _TopCircleButton({
    required this.icon,
    required this.iconColor,
    required this.onTap,
    this.dotColor,
  });

  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;
  final Color? dotColor;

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
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.72),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.82)),
                ),
                child: Icon(icon, size: 24, color: iconColor),
              ),
              if (dotColor != null)
                Positioned(
                  top: 11,
                  right: 11,
                  child: Container(
                    height: 8,
                    width: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: dotColor,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.icon,
    required this.iconTint,
    required this.iconBackground,
    required this.title,
    required this.body,
    required this.isDark,
  });

  final IconData icon;
  final Color iconTint;
  final Color iconBackground;
  final String title;
  final String body;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.66),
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconBackground,
            ),
            child: Icon(icon, color: iconTint, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? const Color(0xFFF1F5FB)
                        : const Color(0xFF2F3630),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  body,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: isDark
                        ? const Color(0xFF9BAABB)
                        : const Color(0xFF5E6976),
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

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isDark,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF6B8E7B);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.66),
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primary.withValues(alpha: 0.12),
                ),
                child: Icon(icon, color: primary, size: 26),
              ),
              const SizedBox(height: 14),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? const Color(0xFFF1F5FB)
                      : const Color(0xFF2F3630),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FamilyDashboardNav extends StatelessWidget {
  const _FamilyDashboardNav({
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
                child: _NavItem(
                  icon: Icons.home_rounded,
                  label: 'Home',
                  active: true,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onHomeTap,
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.monitor_heart_outlined,
                  label: 'Health',
                  active: false,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onHealthTap,
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.photo_library_outlined,
                  label: 'Memories',
                  active: false,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onMemoriesTap,
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: 'Messages',
                  active: false,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onMessagesTap,
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.call_outlined,
                  label: 'Call',
                  active: false,
                  activeColor: const Color(0xFF6B8E7B),
                  inactiveColor: titleColor.withValues(alpha: 0.42),
                  onTap: onCallTap,
                ),
              ),
              Expanded(
                child: _NavItem(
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

class _NavItem extends StatelessWidget {
  const _NavItem({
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

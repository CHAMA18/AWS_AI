import 'dart:ui';

import 'package:flutter/material.dart';

import '../widgets/family_gemini_section.dart';
import '../widgets/post_login_bottom_nav.dart';
import '../widgets/presence_sidebar.dart';
import 'notifications_screen.dart';

class FamilyGeminiScreen extends StatelessWidget {
  const FamilyGeminiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFF9F7F2);
    const primary = Color(0xFF4A6741);
    final titleColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF334155);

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
                    color: (isDark
                            ? const Color(0xFF2B394A)
                            : const Color(0xFFE2E8F0))
                        .withValues(alpha: isDark ? 0.9 : 0.6),
                  ),
                ),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: SafeArea(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(32, 86, 32, 40),
                        child: const FamilyGeminiSection(),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color(0x66162230)
                                    : Colors.white.withValues(alpha: 0.4),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _TopBarButton(
                                    icon: Icons.menu_rounded,
                                    iconColor: titleColor,
                                    onTap: () {
                                      showPresenceSidebar(
                                        context,
                                        activeTab: PostLoginTab.family,
                                        onHomeTap: () =>
                                            Navigator.of(context).pop(),
                                        onHealthTap: () =>
                                            Navigator.of(context).pop(),
                                        onMemoryTap: () =>
                                            Navigator.of(context).pop(),
                                        onFamilyTap: () =>
                                            Navigator.of(context).pop(),
                                      );
                                    },
                                  ),
                                  _TopBarButton(
                                    icon: Icons.notifications_none_rounded,
                                    iconColor: primary,
                                    backgroundColor: isDark
                                        ? const Color(0x99213142)
                                        : Colors.white.withValues(alpha: 0.6),
                                    borderColor: isDark
                                        ? const Color(0xFF314256)
                                        : Colors.white.withValues(alpha: 0.45),
                                    onTap: () => NotificationsScreen.open(context),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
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

class _TopBarButton extends StatelessWidget {
  const _TopBarButton({
    required this.icon,
    required this.iconColor,
    required this.onTap,
    this.backgroundColor = Colors.transparent,
    this.borderColor = Colors.transparent,
  });

  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final Color borderColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Ink(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: backgroundColor,
            border: Border.all(color: borderColor),
          ),
          child: Icon(icon, size: 28, color: iconColor),
        ),
      ),
    );
  }
}

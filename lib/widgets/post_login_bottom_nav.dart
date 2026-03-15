import 'dart:ui';

import 'package:flutter/material.dart';

enum PostLoginTab { home, health, memory, family }

class PostLoginBottomNav extends StatelessWidget {
  const PostLoginBottomNav({
    super.key,
    required this.activeTab,
    this.onHomeTap,
    this.onHealthTap,
    this.onMemoryTap,
    this.onFamilyTap,
    this.backgroundColor,
    this.borderColor,
    this.activeColor,
    this.inactiveColor,
  });

  final PostLoginTab activeTab;
  final VoidCallback? onHomeTap;
  final VoidCallback? onHealthTap;
  final VoidCallback? onMemoryTap;
  final VoidCallback? onFamilyTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? activeColor;
  final Color? inactiveColor;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final resolvedBackgroundColor =
        backgroundColor ??
        (isDark ? const Color(0xE0162230) : const Color(0xD1FFFFFF));
    final resolvedBorderColor =
        borderColor ??
        (isDark ? const Color(0xFF2B394A) : const Color(0xFFE2E8F0));
    final resolvedActiveColor = activeColor ?? const Color(0xFF4A6741);
    final resolvedInactiveColor =
        inactiveColor ??
        (isDark ? const Color(0xFF7F93AA) : const Color(0xFF94A3B8));

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 14, 12, 22),
          decoration: BoxDecoration(
            color: resolvedBackgroundColor,
            border: Border(
              top: BorderSide(color: resolvedBorderColor, width: 1),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _PostLoginBottomNavItem(
                  label: 'Home',
                  icon: Icons.home_rounded,
                  active: activeTab == PostLoginTab.home,
                  activeColor: resolvedActiveColor,
                  inactiveColor: resolvedInactiveColor,
                  onTap: onHomeTap,
                ),
                _PostLoginBottomNavItem(
                  label: 'Health',
                  icon: Icons.monitor_heart_outlined,
                  active: activeTab == PostLoginTab.health,
                  activeColor: resolvedActiveColor,
                  inactiveColor: resolvedInactiveColor,
                  onTap: onHealthTap,
                ),
                _PostLoginBottomNavItem(
                  label: 'Memory',
                  icon: Icons.psychology_alt_outlined,
                  active: activeTab == PostLoginTab.memory,
                  activeColor: resolvedActiveColor,
                  inactiveColor: resolvedInactiveColor,
                  onTap: onMemoryTap,
                ),
                _PostLoginBottomNavItem(
                  label: 'Family',
                  icon: Icons.group_outlined,
                  active: activeTab == PostLoginTab.family,
                  activeColor: resolvedActiveColor,
                  inactiveColor: resolvedInactiveColor,
                  onTap: onFamilyTap,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PostLoginBottomNavItem extends StatelessWidget {
  const _PostLoginBottomNavItem({
    required this.label,
    required this.icon,
    required this.active,
    required this.activeColor,
    required this.inactiveColor,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final bool active;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? activeColor : inactiveColor;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 28, color: color),
              const SizedBox(height: 4),
              Text(
                label.toUpperCase(),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                  letterSpacing: 1.1,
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

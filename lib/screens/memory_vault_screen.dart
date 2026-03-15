import 'dart:ui';

import 'package:flutter/material.dart';

import '../navigation/post_login_navigation.dart';
import '../widgets/post_login_bottom_nav.dart';
import '../widgets/presence_sidebar.dart';

class MemoryVaultScreen extends StatelessWidget {
  const MemoryVaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFFDFCf8);
    const primary = Color(0xFF0F6DF0);
    const sage = Color(0xFF86A38E);
    final warmSage = isDark ? const Color(0xFF2A394A) : const Color(0xFFE9ECE6);
    final premiumShadow = isDark
        ? const Color(0x24000000)
        : const Color(0x2686A38E);
    final shellBorder = isDark
        ? const Color(0xFF2B394A)
        : const Color(0xFFF1F5F9);
    final titleColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF111827);
    final mutedColor = isDark
        ? const Color(0xFF7F93AA)
        : const Color(0xFF94A3B8);
    final quoteColor = isDark
        ? const Color(0xFF94A6BA)
        : const Color(0xFF64748B);
    const storyImage =
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCZIgLSU1dRWjF0w73TG7S5rp4iE-xPNdjHXDCJ0rzji4x9oZHVw-OeDLf7mE19k5LwlHXMHXsmvYKdudqSu7Tpq9Og5M1juDuLlxVnsCL7_QIWQsm7sptsxKPUFbqJXDwo67PMJ81rRD4lABBJ_N-xCc0OxEAQchH7z1Q-MMxBa0Q73tNr0xs3rNpLZNLWr6P8yQNUH9eAwZYLdDzDKmgKW1W2Aa8cR9rzyzmYgF4SJllQUQmh_qXfdE0bWP8YUDxMLN2KB3eKx4A';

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
                                      activeTab: PostLoginTab.memory,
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
                                  iconColor: sage,
                                  iconSize: 32,
                                ),
                                Expanded(
                                  child: Text(
                                    'Memory Vault',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      fontStyle: FontStyle.italic,
                                      color: titleColor,
                                    ),
                                  ),
                                ),
                                _MemoryCircleButton(
                                  icon: Icons.search_rounded,
                                  iconColor: sage,
                                  onTap: () {},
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
                                148,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? const Color(0xFF162230)
                                          : const Color(0xFFFDFBF6),
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(color: warmSage),
                                      boxShadow: [
                                        BoxShadow(
                                          color: premiumShadow,
                                          blurRadius: 30,
                                          offset: Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(24),
                                      child: Stack(
                                        children: [
                                          SizedBox(
                                            height: 256,
                                            width: double.infinity,
                                            child: Image.network(
                                              storyImage,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Positioned.fill(
                                            child: DecoratedBox(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                  colors: [
                                                    background.withValues(
                                                      alpha: 0.4,
                                                    ),
                                                    background.withValues(
                                                      alpha: 0.84,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            left: 20,
                                            right: 20,
                                            bottom: 20,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(18),
                                              child: BackdropFilter(
                                                filter: ImageFilter.blur(
                                                  sigmaX: 12,
                                                  sigmaY: 12,
                                                ),
                                                child: Container(
                                                  padding: const EdgeInsets.all(
                                                    20,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color:
                                                        (isDark
                                                                ? const Color(
                                                                    0xE61A2634,
                                                                  )
                                                                : Colors.white)
                                                            .withValues(
                                                              alpha: isDark
                                                                  ? 0.92
                                                                  : 0.8,
                                                            ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          18,
                                                        ),
                                                    border: Border.all(
                                                      color: isDark
                                                          ? const Color(
                                                              0xFF2C3A4B,
                                                            )
                                                          : Colors.white
                                                                .withValues(
                                                                  alpha: 0.5,
                                                                ),
                                                    ),
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Text(
                                                        'STORY OF THE DAY',
                                                        style: TextStyle(
                                                          fontSize: 11,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                          letterSpacing: 1.8,
                                                          color: sage,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        height: 10,
                                                      ),
                                                      Text(
                                                        'Would you like to talk about your wedding day again?',
                                                        style: TextStyle(
                                                          fontSize: 28,
                                                          height: 1.25,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: titleColor,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        height: 16,
                                                      ),
                                                      TextButton(
                                                        onPressed: () {},
                                                        style: TextButton.styleFrom(
                                                          padding:
                                                              EdgeInsets.zero,
                                                          tapTargetSize:
                                                              MaterialTapTargetSize
                                                                  .shrinkWrap,
                                                          minimumSize:
                                                              Size.zero,
                                                          foregroundColor:
                                                              primary,
                                                        ),
                                                        child: const Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Text(
                                                              'Begin reminiscing',
                                                              style: TextStyle(
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                              ),
                                                            ),
                                                            SizedBox(width: 4),
                                                            Icon(
                                                              Icons
                                                                  .arrow_forward_rounded,
                                                              size: 16,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 26),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'MEMORY COLLECTIONS',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1.7,
                                            color: mutedColor,
                                          ),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {},
                                        style: TextButton.styleFrom(
                                          minimumSize: Size.zero,
                                          padding: EdgeInsets.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          foregroundColor: sage,
                                        ),
                                        child: const Text(
                                          'VIEW ALL',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1.0,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  const _MemoryCollectionCard(
                                    icon: Icons.menu_book_rounded,
                                    iconBackground: Color(0xFFFDFBF6),
                                    iconColor: sage,
                                    title: 'Life Stories',
                                    subtitle: '12 chapters recorded',
                                  ),
                                  const SizedBox(height: 14),
                                  const _MemoryCollectionCard(
                                    icon: Icons.favorite_rounded,
                                    iconBackground: Color(0xFFFFF1F2),
                                    iconColor: Color(0xFFF9A8B2),
                                    title: 'Family Moments',
                                    subtitle: '84 shared memories',
                                  ),
                                  const SizedBox(height: 14),
                                  const _MemoryCollectionCard(
                                    icon: Icons.wb_sunny_rounded,
                                    iconBackground: Color(0xFFFFFBEB),
                                    iconColor: Color(0xFFFBBF24),
                                    title: 'Daily Highlights',
                                    subtitle: 'Updated this morning',
                                  ),
                                  const SizedBox(height: 22),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24,
                                      vertical: 24,
                                    ),
                                    decoration: BoxDecoration(
                                      color: warmSage.withValues(
                                        alpha: isDark ? 0.34 : 0.7,
                                      ),
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(color: warmSage),
                                    ),
                                    child: Text(
                                      '"Every memory is a thread in the beautiful tapestry of your life."',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 22,
                                        height: 1.4,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FontStyle.italic,
                                        color: quoteColor,
                                      ),
                                    ),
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
                    right: 24,
                    bottom: 108,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {},
                        customBorder: const CircleBorder(),
                        child: Ink(
                          height: 64,
                          width: 64,
                          decoration: const BoxDecoration(
                            color: sage,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x2A000000),
                                blurRadius: 20,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.mic_none_rounded,
                            size: 30,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: PostLoginBottomNav(
                      activeTab: PostLoginTab.memory,
                      activeColor: sage,
                      backgroundColor: isDark
                          ? const Color(0xE0162230)
                          : const Color(0xE6FFFFFF),
                      onHomeTap: () =>
                          navigateToPostLoginTab(context, PostLoginTab.home),
                      onHealthTap: () =>
                          navigateToPostLoginTab(context, PostLoginTab.health),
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

class _MemoryCircleButton extends StatelessWidget {
  const _MemoryCircleButton({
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
            color: isDark ? const Color(0xFF162230) : Colors.white,
            border: Border.all(
              color: isDark ? const Color(0xFF2C3A4B) : const Color(0xFFE9ECE6),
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
          child: Icon(icon, size: 22, color: iconColor),
        ),
      ),
    );
  }
}

class _MemoryCollectionCard extends StatelessWidget {
  const _MemoryCollectionCard({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: isDark ? const Color(0xFF162230) : Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color:
                  (isDark ? const Color(0xFF2C3A4B) : const Color(0xFFE9ECE6))
                      .withValues(alpha: isDark ? 1 : 0.65),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? const Color(0x22000000)
                    : const Color(0x2686A38E),
                blurRadius: 30,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 30, color: iconColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? const Color(0xFFF1F5FB)
                            : const Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? const Color(0xFF94A6BA)
                            : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 26,
                color: isDark
                    ? const Color(0xFF607286)
                    : const Color(0xFFCBD5E1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../navigation/post_login_navigation.dart';
import '../widgets/post_login_bottom_nav.dart';
import '../widgets/presence_sidebar.dart';

class FamilyBridgeScreen extends StatelessWidget {
  const FamilyBridgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFF5F7F8);
    const sage = Color(0xFF86A38E);
    final warmSage = isDark ? const Color(0xFF2A394A) : const Color(0xFFE9ECE6);
    const primary = Color(0xFF0F6DF0);
    final shellBorder = isDark
        ? const Color(0xFF2B394A)
        : const Color(0xFFF1F5F9);
    final titleColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF111827);
    final mutedColor = isDark
        ? const Color(0xFF7F93AA)
        : const Color(0xFF94A3B8);
    final cardShadow = isDark
        ? const Color(0x26000000)
        : const Color(0x2686A38E);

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
                                      activeTab: PostLoginTab.family,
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
                                    'Family Bridge',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      fontStyle: FontStyle.italic,
                                      color: titleColor,
                                    ),
                                  ),
                                ),
                                _FamilyCircleButton(
                                  icon: Icons.notifications_none_rounded,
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
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'FAMILY CIRCLE',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1.8,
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
                                          'ADD MEMBER',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: const Row(
                                      children: [
                                        _FamilyMemberAvatar(
                                          name: 'Sarah',
                                          imageUrl:
                                              'https://lh3.googleusercontent.com/aida-public/AB6AXuBieh8Rx5hhGrNgXfbTjpiG_xoctCTVc_GqGPHjc_1bno38ml01Kvqexidw-mfwHj9KCuRFx16B0gFhvZa6PSwE6gzrZVL1H0SbiMoCmZIWTHxeg7aV8siQRWbHz9r9ul_1cdp5SSpMEJoT6i4IYXHX83EbvFFttDBlVFarLCgUEFO6GKUgh0I_OsT2UJiRrmEp2B1GACcwVfYVGmwhUCUFWv93bkEOMR06ZQykZKS9tsNOldtFdNEA3r6UsGV8sTZsRHtRUf1qMiM',
                                          online: true,
                                          highlighted: true,
                                        ),
                                        SizedBox(width: 20),
                                        _FamilyMemberAvatar(
                                          name: 'Michael',
                                          imageUrl:
                                              'https://lh3.googleusercontent.com/aida-public/AB6AXuDJezMhJdpUBPWNcMAkLbpliKBUsecL8RG5cRBJAgquDzmw3X31oMZs3VNsb9UdnmVDqsRxFhSY_65EsvludtZpdPb6L4T0kUYVFwKMOmvsuyJuHG1VW85VGR4FLpGwuqDvYFnPDPCB45sp7gpLSovWwkThW_j-xIFL3UHjZ61G6xgevyBQZ2u7P9sTw46uGc18ptZ0aASq6YldttrKfm0FlxAhk20Y2_mPjCIrsXFxM28rqKq_LhmrDqc7duzs8-CH5BHLCO1wMu8',
                                          online: true,
                                        ),
                                        SizedBox(width: 20),
                                        _FamilyMemberAvatar(
                                          name: 'Leo',
                                          imageUrl:
                                              'https://lh3.googleusercontent.com/aida-public/AB6AXuA4KhAOcsWy8GWGLtVkHu8tgVzVxmLRxuhaWpAysQ4PpbdWQ-AciuQyPpHWx5AFhL946rcMC1Y1ojCsQqVVqW6sdNJz6vjUTZ2kgu5bhKFHsuOwNlQgli_GNLe4o6_mpZ97iU55id7Of1e9ZZfaPMU6rYk3jqLwcYEJAR9VjnqwkZhLc8tKvAhhrvLRe9XcYZBCHas2g12vVTeIgBcESPi3fPhJgcl2OiWs47x-bFJPKdfWCo2erfRZtg5I4OrhkaFzmaVDzZ0LDho',
                                        ),
                                        SizedBox(width: 20),
                                        _FamilyMemberAvatar(
                                          name: 'Emma',
                                          imageUrl:
                                              'https://lh3.googleusercontent.com/aida-public/AB6AXuAiVaAMtUN4fiEymUNB8Vs0h7jEWfU2KBW46D-VyFxQ8BvnR36hom1w9zQ8c2LVAWPKdW8VVllPCzlhy43ZBwomMs4X9FS3U6fsobJR9Lg99t6BqlfjjrERTvJsSjF5C8MrqXSXN6SjpIV2jantz9i1rrZqvmvYgigKJrAAxwvzs45DH0nHEMbWDsezzbZeJkqbz70psuw-jmp3gAjQZuHpcLL_qOnmGBhOT5P4DLEmodThTNR61ytwRSnISPUqUpwXsMWSs9_vhy0',
                                          online: true,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 28),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? const Color(0xFF162230)
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(
                                        color: warmSage.withValues(alpha: 0.5),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: cardShadow,
                                          blurRadius: 30,
                                          offset: Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 16,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                (isDark
                                                        ? const Color(
                                                            0xFF1A2634,
                                                          )
                                                        : const Color(
                                                            0xFFFDFBF6,
                                                          ))
                                                    .withValues(alpha: 0.9),
                                            borderRadius:
                                                const BorderRadius.vertical(
                                                  top: Radius.circular(24),
                                                ),
                                            border: Border(
                                              bottom: BorderSide(
                                                color: warmSage.withValues(
                                                  alpha: 0.4,
                                                ),
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.auto_awesome_rounded,
                                                size: 20,
                                                color: sage,
                                              ),
                                              const SizedBox(width: 10),
                                              const Expanded(
                                                child: Text(
                                                  'LATEST UPDATE',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w800,
                                                    letterSpacing: 1.8,
                                                    color: sage,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                '14m ago',
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w500,
                                                  color: mutedColor.withValues(
                                                    alpha: 0.95,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(24),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Sarah shared a video: "The kids at the park today"',
                                                style: TextStyle(
                                                  fontSize: 28,
                                                  height: 1.25,
                                                  fontWeight: FontWeight.w600,
                                                  color: titleColor,
                                                ),
                                              ),
                                              const SizedBox(height: 18),
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                                child: Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    AspectRatio(
                                                      aspectRatio: 16 / 9,
                                                      child: Image.network(
                                                        'https://lh3.googleusercontent.com/aida-public/AB6AXuDyhkP477-Rr6-5qYuTtQZBHMo9HUYoKHU5KWJomVskr7cMN0e6yZyjjzkJLrlaMoNULuZmFRBGfs3IridRGMAyA6GzbT4BOB5rtOgz2JCX2R-HmWLTO_9cB_KJ8T3gfTfMZ5q8e7o_1ZTv5f5mLqhfxyFWx2BSmxgA_v-A_v-oEH00fTD2aj4K6Sl7o2eDN97BuceCm09nBCmeyIk3Qb8aXLNabOt4gwA01wT1T3gE1ZETjgGiG0atev1uYLj1attVO5GmshJqdvA',
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                    Container(
                                                      height: 56,
                                                      width: 56,
                                                      decoration: BoxDecoration(
                                                        color: Colors.white
                                                            .withValues(
                                                              alpha: 0.9,
                                                            ),
                                                        shape: BoxShape.circle,
                                                        boxShadow: const [
                                                          BoxShadow(
                                                            color: Color(
                                                              0x220F172A,
                                                            ),
                                                            blurRadius: 16,
                                                            offset: Offset(
                                                              0,
                                                              6,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      child: const Icon(
                                                        Icons
                                                            .play_arrow_rounded,
                                                        size: 34,
                                                        color: primary,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(height: 18),
                                              SizedBox(
                                                width: double.infinity,
                                                child: FilledButton.tonal(
                                                  onPressed: () {},
                                                  style: FilledButton.styleFrom(
                                                    backgroundColor: primary
                                                        .withValues(alpha: 0.1),
                                                    foregroundColor: primary,
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 14,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            14,
                                                          ),
                                                    ),
                                                  ),
                                                  child: const Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Icon(
                                                        Icons
                                                            .chat_bubble_rounded,
                                                        size: 18,
                                                      ),
                                                      SizedBox(width: 8),
                                                      Text(
                                                        'Send a Reaction',
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                        ),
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
                                  const SizedBox(height: 22),
                                  const Row(
                                    children: [
                                      Expanded(
                                        child: _FamilyActionButton(
                                          filled: true,
                                          icon: Icons.videocam_rounded,
                                          label: 'Video Call',
                                        ),
                                      ),
                                      SizedBox(width: 16),
                                      Expanded(
                                        child: _FamilyActionButton(
                                          icon: Icons.mic_rounded,
                                          label: 'Voice Message',
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 28),
                                  Text(
                                    'RECENT HIGHLIGHTS',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.8,
                                      color: mutedColor,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  const _FamilyHighlightTile(
                                    icon: Icons.draw_rounded,
                                    iconBackground: Color(0xFFFFF1F2),
                                    iconColor: Color(0xFFFB7185),
                                    titleBold: 'Grandson Leo',
                                    titleRest: ' sent a drawing',
                                    subtitle: 'Yesterday at 4:30 PM',
                                  ),
                                  const SizedBox(height: 12),
                                  const _FamilyHighlightTile(
                                    icon: Icons.cake_rounded,
                                    iconBackground: Color(0xFFFFFBEB),
                                    iconColor: Color(0xFFF59E0B),
                                    titleBold: 'Michael',
                                    titleRest: ' updated the Family Calendar',
                                    subtitle: '2 days ago',
                                  ),
                                  const SizedBox(height: 24),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24,
                                      vertical: 24,
                                    ),
                                    decoration: BoxDecoration(
                                      color: warmSage.withValues(alpha: 0.38),
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(
                                        color: warmSage.withValues(alpha: 0.5),
                                      ),
                                    ),
                                    child: Text(
                                      '"Family is the compass that guides us; they are the inspiration to reach great heights, and our comfort when we occasionally falter."',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 16,
                                        height: 1.65,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FontStyle.italic,
                                        color: isDark
                                            ? const Color(0xFF94A6BA)
                                            : const Color(0xFF64748B),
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
                          decoration: BoxDecoration(
                            color: sage,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isDark
                                  ? const Color(0xFF162230)
                                  : Colors.white,
                              width: 4,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: isDark
                                    ? const Color(0x40000000)
                                    : const Color(0x33000000),
                                blurRadius: 24,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.auto_awesome_rounded,
                            size: 28,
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
                      activeTab: PostLoginTab.family,
                      activeColor: sage,
                      backgroundColor: isDark
                          ? const Color(0xF2162230)
                          : const Color(0xF2FFFFFF),
                      onHomeTap: () =>
                          navigateToPostLoginTab(context, PostLoginTab.home),
                      onHealthTap: () =>
                          navigateToPostLoginTab(context, PostLoginTab.health),
                      onMemoryTap: () =>
                          navigateToPostLoginTab(context, PostLoginTab.memory),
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

class _FamilyCircleButton extends StatelessWidget {
  const _FamilyCircleButton({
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

class _FamilyMemberAvatar extends StatelessWidget {
  const _FamilyMemberAvatar({
    required this.name,
    required this.imageUrl,
    this.online = false,
    this.highlighted = false,
  });

  final String name;
  final String imageUrl;
  final bool online;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        SizedBox(
          height: 82,
          width: 82,
          child: Stack(
            children: [
              Positioned.fill(
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: highlighted
                          ? const Color(0xFF86A38E)
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.network(imageUrl, fit: BoxFit.cover),
                  ),
                ),
              ),
              if (online)
                Positioned(
                  right: 4,
                  bottom: 4,
                  child: Container(
                    height: 16,
                    width: 16,
                    decoration: BoxDecoration(
                      color: const Color(0xFF22C55E),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isDark ? const Color(0xFFF1F5FB) : const Color(0xFF111827),
          ),
        ),
      ],
    );
  }
}

class _FamilyActionButton extends StatelessWidget {
  const _FamilyActionButton({
    required this.icon,
    required this.label,
    this.filled = false,
  });

  final IconData icon;
  final String label;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = filled
        ? const Color(0xFF86A38E)
        : isDark
        ? const Color(0xFF162230)
        : Colors.white;
    final foreground = filled
        ? Colors.white
        : isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF111827);
    final iconBackground = filled
        ? Colors.white.withValues(alpha: 0.2)
        : isDark
        ? const Color(0xFF1A2634)
        : const Color(0xFFFDFBF6);
    final iconColor = filled ? Colors.white : const Color(0xFF86A38E);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(24),
            border: filled
                ? null
                : Border.all(
                    color: isDark
                        ? const Color(0xFF2C3A4B)
                        : const Color(0xFFE9ECE6),
                  ),
            boxShadow: filled
                ? [
                    BoxShadow(
                      color: isDark
                          ? const Color(0x40000000)
                          : const Color(0x33000000),
                      blurRadius: 18,
                      offset: Offset(0, 10),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: isDark
                          ? const Color(0x22000000)
                          : const Color(0x2686A38E),
                      blurRadius: 30,
                      offset: Offset(0, 10),
                    ),
                  ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 30, color: iconColor),
              ),
              const SizedBox(height: 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FamilyHighlightTile extends StatelessWidget {
  const _FamilyHighlightTile({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.titleBold,
    required this.titleRest,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String titleBold;
  final String titleRest;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: (isDark ? const Color(0xFF162230) : Colors.white).withValues(
          alpha: isDark ? 0.8 : 0.5,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: (isDark ? const Color(0xFF2C3A4B) : const Color(0xFFE9ECE6))
              .withValues(alpha: isDark ? 1 : 0.4),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 22, color: iconColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: titleBold,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      TextSpan(text: titleRest),
                    ],
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.3,
                      color: isDark
                          ? const Color(0xFFF1F5FB)
                          : const Color(0xFF334155),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: isDark
                        ? const Color(0xFF7F93AA)
                        : const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            size: 22,
            color: isDark ? const Color(0xFF607286) : const Color(0xFFCBD5E1),
          ),
        ],
      ),
    );
  }
}

import 'dart:ui';

import 'package:flutter/material.dart';

import '../navigation/post_login_navigation.dart';
import '../navigation/presence_page_route.dart';
import '../widgets/presence_sidebar.dart';
import '../widgets/post_login_bottom_nav.dart';
import 'family_health_analytics_screen.dart';
import 'family_memories_screen.dart';
import 'video_call_screen.dart';

class FamilyMessagesScreen extends StatelessWidget {
  const FamilyMessagesScreen({super.key});

  void _openMemories(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PresencePageRoute<void>(
        child: const FamilyMemoriesScreen(),
      ),
    );
  }

  void _openHealthAnalytics(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PresencePageRoute<void>(
        child: const FamilyHealthAnalyticsScreen(),
      ),
    );
  }

  void _openCall(BuildContext context) {
    Navigator.of(context).push(
      PresencePageRoute<void>(
        child: const VideoCallScreen(
          roomName: 'presencekeeper-family-bridge',
          displayName: 'Margaret Roberts',
        ),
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
    const sageDark = Color(0xFF42554A);
    const sage = Color(0xFF849A8A);
    const sageLight = Color(0xFFE2E8E4);
    const coral = Color(0xFFDE8B7B);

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
                                padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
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
                                      icon: Icons.arrow_back_ios_new_rounded,
                                      iconColor: sageDark,
                                      onTap: () => Navigator.of(context).pop(),
                                    ),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          Text(
                                            'Grandma Eleanor',
                                            style: TextStyle(
                                              fontSize: 21,
                                              fontWeight: FontWeight.w700,
                                              color: titleColor,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            'Active now',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: sage,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    _HeaderIconButton(
                                      icon: Icons.more_horiz_rounded,
                                      iconColor: sageDark,
                                      onTap: () {},
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(18, 20, 18, 228),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: sageLight.withValues(alpha: 0.48),
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                      child: Text(
                                        'TODAY',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.1,
                                          color: sageDark.withValues(alpha: 0.72),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 22),
                                  const _IncomingTextMessage(),
                                  const SizedBox(height: 18),
                                  const _OutgoingPhotoMessage(),
                                  const SizedBox(height: 18),
                                  const _IncomingVoiceMessage(),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 112,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 38,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: const [
                              _PromptChip('Ask about the roses'),
                              SizedBox(width: 8),
                              _PromptChip('Share weekend plans'),
                              SizedBox(width: 8),
                              _PromptChip('Send a hug'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: sage),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x1F849A8A),
                                blurRadius: 20,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 6),
                              Container(
                                height: 10,
                                width: 10,
                                decoration: const BoxDecoration(
                                  color: coral,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                '0:12',
                                style: TextStyle(
                                  color: coral,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 14),
                              const Expanded(child: _RecordingWaveform()),
                              const SizedBox(width: 8),
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.delete_outline_rounded),
                                color: sageDark,
                              ),
                              Container(
                                height: 42,
                                width: 42,
                                decoration: const BoxDecoration(
                                  color: sageDark,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  onPressed: () {},
                                  icon: const Icon(Icons.send_rounded),
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 14,
                    child: _FamilyMessagesNav(
                      backgroundColor: background.withValues(alpha: 0.92),
                      titleColor: titleColor,
                      onHomeTap: () => Navigator.of(context).pop(),
                      onHealthTap: () => _openHealthAnalytics(context),
                      onMemoriesTap: () => _openMemories(context),
                      onMessagesTap: () {},
                      onCallTap: () => _openCall(context),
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
          child: Icon(icon, size: 24, color: iconColor),
        ),
      ),
    );
  }
}

class _IncomingTextMessage extends StatelessWidget {
  const _IncomingTextMessage();

  @override
  Widget build(BuildContext context) {
    return const _MessageShell(
      isOutgoing: false,
      time: '10:15 AM',
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          "Good morning! The weather is lovely today. I'm going to spend some time in the garden planting those new roses.",
          style: TextStyle(
            color: Color(0xFF2C332F),
            fontSize: 15,
            height: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _OutgoingPhotoMessage extends StatelessWidget {
  const _OutgoingPhotoMessage();

  @override
  Widget build(BuildContext context) {
    return _MessageShell(
      isOutgoing: true,
      time: '10:30 AM',
      showDelivered: true,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF42554A),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuA4uen2wKghFc37qNgDlXIEe1p65kHYXJ9dtsgNGh2Iv07efHwRovZtYrFa5Yv2Je2A18cTCbresNa40ojqJ7AdgTTm2GyX0oWJAehVXkJ3cfgV58Mzs_7UXeuH7FQzuKo01WoGLytuCc3YycCokbmznI1j9SJoBqprB4cJZ9LUyoioUG_6nm5wysUHswxFClqcrwx335urbTJpvUg6vJT2I9swH1G7niqI52G6hTLielZapnew6P17R1y_KstEd_oqNslZfrG2vZE',
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(8, 10, 8, 6),
              child: Text(
                "That sounds wonderful! Here's a photo of my garden this morning. Love you!",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.45,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IncomingVoiceMessage extends StatelessWidget {
  const _IncomingVoiceMessage();

  @override
  Widget build(BuildContext context) {
    return _MessageShell(
      isOutgoing: false,
      time: '11:05 AM',
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8E4),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Color(0xFF42554A),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Voice Message',
                            style: TextStyle(
                              color: Color(0xFF2C332F),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Spacer(),
                          Text(
                            '0:45',
                            style: TextStyle(
                              color: Color(0x995E6B6A),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      _VoiceWaveform(),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 14),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Color(0x1A849A8A)),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.record_voice_over_rounded,
                      size: 16,
                      color: Color(0xFF849A8A),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '"Oh, they look beautiful! The weather is just perfect for it today. I\'m taking a little break on the porch right now."',
                      style: TextStyle(
                        color: Color(0xCC42554A),
                        fontSize: 13,
                        height: 1.45,
                        fontStyle: FontStyle.italic,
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
  }
}

class _MessageShell extends StatelessWidget {
  const _MessageShell({
    required this.isOutgoing,
    required this.time,
    required this.child,
    this.showDelivered = false,
  });

  final bool isOutgoing;
  final String time;
  final Widget child;
  final bool showDelivered;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isOutgoing ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: Column(
          crossAxisAlignment: isOutgoing
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: isOutgoing ? Colors.transparent : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(22),
                  topRight: const Radius.circular(22),
                  bottomLeft: const Radius.circular(22),
                  bottomRight: const Radius.circular(22),
                ),
                border: isOutgoing
                    ? null
                    : Border.all(color: const Color(0x1A849A8A)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0D0F172A),
                    blurRadius: 12,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: child,
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: const TextStyle(
                    color: Color(0x805E6B6A),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (showDelivered) ...[
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.done_all_rounded,
                    size: 14,
                    color: Color(0xFF639D95),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _VoiceWaveform extends StatelessWidget {
  const _VoiceWaveform();

  @override
  Widget build(BuildContext context) {
    const heights = <double>[
      10,
      18,
      24,
      14,
      20,
      10,
      18,
      10,
      24,
      14,
      10,
      10,
      18,
      10,
      14,
    ];
    return Row(
      children: List.generate(heights.length, (index) {
        final active = index < 11;
        return Container(
          width: 4,
          height: heights[index],
          margin: const EdgeInsets.only(right: 3),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF849A8A) : const Color(0xFFE2E8E4),
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}

class _PromptChip extends StatelessWidget {
  const _PromptChip(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.84),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0x33849A8A)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0F172A),
            blurRadius: 10,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.auto_awesome_rounded,
            size: 14,
            color: Color(0xFF639D95),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF42554A),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecordingWaveform extends StatelessWidget {
  const _RecordingWaveform();

  @override
  Widget build(BuildContext context) {
    const heights = <double>[12, 24, 16, 30, 18, 26, 12, 20, 16, 8, 4, 4, 4];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(heights.length, (index) {
        final active = index < 10;
        return Container(
          width: 3,
          height: heights[index],
          margin: const EdgeInsets.only(right: 4),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF849A8A) : const Color(0x33849A8A),
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}

class _FamilyMessagesNav extends StatelessWidget {
  const _FamilyMessagesNav({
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
                  active: false,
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
                  active: true,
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

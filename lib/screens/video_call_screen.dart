import 'dart:ui';

import 'package:flutter/material.dart';

import '../widgets/jitsi_meet_embed.dart';

class VideoCallScreen extends StatelessWidget {
  const VideoCallScreen({
    super.key,
    required this.roomName,
    required this.displayName,
  });

  final String roomName;
  final String displayName;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFF5F7F8);
    final shellBorder = isDark
        ? const Color(0xFF2B394A)
        : const Color(0xFFF1F5F9);
    final titleColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF111827);
    final bodyColor = isDark
        ? const Color(0xFF97A8BA)
        : const Color(0xFF6B7C8F);
    const sage = Color(0xFF86A38E);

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
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          _VideoCallCircleButton(
                            icon: Icons.arrow_back_rounded,
                            iconColor: sage,
                            onTap: () => Navigator.of(context).pop(),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'Family Video Call',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    fontStyle: FontStyle.italic,
                                    color: titleColor,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Room: $roomName',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: bodyColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 44),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color(0xCC162230)
                                    : Colors.white.withValues(alpha: 0.82),
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: sage.withValues(alpha: 0.22),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: sage.withValues(alpha: 0.08),
                                    blurRadius: 26,
                                    offset: const Offset(0, 12),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Stay close, face to face.',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: titleColor,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'This secure Jitsi room opens directly inside PresenceKeeper so the family never has to leave the platform.',
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1.55,
                                      color: bodyColor,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(22),
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? const Color(0xFF0D1620)
                                              : const Color(0xFFF8FBF7),
                                        ),
                                        child: buildJitsiMeetEmbed(
                                          roomName: roomName,
                                          displayName: displayName,
                                        ),
                                      ),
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
            ),
          );
        },
      ),
    );
  }
}

class _VideoCallCircleButton extends StatelessWidget {
  const _VideoCallCircleButton({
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
              color: isDark ? const Color(0xFF2C3A4B) : const Color(0xFFE9ECE6),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? const Color(0x22000000)
                    : const Color(0x120F172A),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, size: 22, color: iconColor),
        ),
      ),
    );
  }
}

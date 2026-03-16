import 'dart:ui';

import 'package:flutter/material.dart';

import '../flows/welcome_flow.dart';
import '../navigation/presence_page_route.dart';
import 'post_login_bottom_nav.dart';
import '../theme/app_theme_controller.dart';

bool _quickControlsExpanded = true;

Future<void> showPresenceSidebar(
  BuildContext context, {
  required PostLoginTab activeTab,
  required VoidCallback onHomeTap,
  required VoidCallback onHealthTap,
  required VoidCallback onMemoryTap,
  required VoidCallback onFamilyTap,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close sidebar',
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (dialogContext, animation, secondaryAnimation) {
      return const SizedBox.shrink();
    },
    transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
      return _PresenceSidebarOverlay(
        hostContext: context,
        animation: animation,
        activeTab: activeTab,
        onHomeTap: onHomeTap,
        onHealthTap: onHealthTap,
        onMemoryTap: onMemoryTap,
        onFamilyTap: onFamilyTap,
      );
    },
  );
}

class PresenceSidebarMenuButton extends StatelessWidget {
  const PresenceSidebarMenuButton({
    super.key,
    required this.onTap,
    this.iconColor = const Color(0xFF6B7C65),
    this.icon = Icons.menu_rounded,
    this.size = 48,
    this.iconSize = 30,
  });

  final VoidCallback onTap;
  final Color iconColor;
  final IconData icon;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          height: size,
          width: size,
          child: Icon(icon, size: iconSize, color: iconColor),
        ),
      ),
    );
  }
}

class _PresenceSidebarOverlay extends StatelessWidget {
  const _PresenceSidebarOverlay({
    required this.hostContext,
    required this.animation,
    required this.activeTab,
    required this.onHomeTap,
    required this.onHealthTap,
    required this.onMemoryTap,
    required this.onFamilyTap,
  });

  final BuildContext hostContext;
  final Animation<double> animation;
  final PostLoginTab activeTab;
  final VoidCallback onHomeTap;
  final VoidCallback onHealthTap;
  final VoidCallback onMemoryTap;
  final VoidCallback onFamilyTap;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final drawerWidth = MediaQuery.of(context).size.width * 0.83;

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppThemeController.instance,
      builder: (context, themeMode, child) {
        final palette = _SidebarPalette.forMode(themeMode == ThemeMode.dark);

        return Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              FadeTransition(
                opacity: curved,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                    child: Container(color: palette.backdropColor),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(-1, 0),
                    end: Offset.zero,
                  ).animate(curved),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: drawerWidth.clamp(0.0, 320.0).toDouble(),
                    ),
                    child: _PresenceSidebarPanel(
                      hostContext: hostContext,
                      activeTab: activeTab,
                      onHomeTap: onHomeTap,
                      onHealthTap: onHealthTap,
                      onMemoryTap: onMemoryTap,
                      onFamilyTap: onFamilyTap,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PresenceSidebarPanel extends StatefulWidget {
  const _PresenceSidebarPanel({
    required this.hostContext,
    required this.activeTab,
    required this.onHomeTap,
    required this.onHealthTap,
    required this.onMemoryTap,
    required this.onFamilyTap,
  });

  final BuildContext hostContext;
  final PostLoginTab activeTab;
  final VoidCallback onHomeTap;
  final VoidCallback onHealthTap;
  final VoidCallback onMemoryTap;
  final VoidCallback onFamilyTap;

  @override
  State<_PresenceSidebarPanel> createState() => _PresenceSidebarPanelState();
}

class _PresenceSidebarPanelState extends State<_PresenceSidebarPanel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late bool _utilitiesExpanded;

  @override
  void initState() {
    super.initState();
    _utilitiesExpanded = _quickControlsExpanded;
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _closeThen(VoidCallback action) {
    final navigator = Navigator.of(context);
    navigator.pop();
    Future.microtask(action);
  }

  void _showMessage(String message) {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(widget.hostContext);
    navigator.pop();
    Future.microtask(() {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    });
  }

  void _toggleUtilitiesExpanded() {
    setState(() {
      _utilitiesExpanded = !_utilitiesExpanded;
      _quickControlsExpanded = _utilitiesExpanded;
    });
  }

  void _confirmDeleteAccount() {
    final palette = _SidebarPalette.forMode(
      AppThemeController.instance.isDarkMode,
    );

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: palette.utilityBackground,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            side: BorderSide(color: palette.utilityBorder),
          ),
          title: Text(
            'Delete Account',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: palette.titleColor,
            ),
          ),
          content: Text(
            'This would permanently remove Eleanor\'s profile and connected history. The action is not connected in this build yet.',
            style: TextStyle(
              fontSize: 15,
              height: 1.5,
              color: palette.inactiveText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: palette.inactiveIcon,
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _showMessage('Delete Account is not connected in this demo.');
              },
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFF4C4C),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Delete',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        );
      },
    );
  }

  void _logOut() {
    final rootNavigator = Navigator.of(widget.hostContext, rootNavigator: true);
    Navigator.of(context).pop();
    Future.microtask(() {
      rootNavigator.pushAndRemoveUntil(
        PresencePageRoute<void>(child: const WelcomeFlow()),
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppThemeController.instance,
      builder: (context, themeMode, child) {
        final palette = _SidebarPalette.forMode(themeMode == ThemeMode.dark);
        final isDarkMode = themeMode == ThemeMode.dark;

        return SafeArea(
          right: false,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(34),
              bottomRight: Radius.circular(34),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                height: double.infinity,
                width: 320,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [palette.panelStart, palette.panelEnd],
                  ),
                  border: Border(right: BorderSide(color: palette.panelBorder)),
                  boxShadow: [
                    BoxShadow(
                      color: palette.panelShadow,
                      blurRadius: 42,
                      offset: const Offset(14, 0),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                height: 88,
                                width: 88,
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: palette.avatarShadow,
                                      blurRadius: 20,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: Image.network(
                                    'https://lh3.googleusercontent.com/aida-public/AB6AXuAQndBZLihauTUwr3-GcMnKbW94ilj9cbyl6sGdsAbDPUGtsqBR04J9qp98q5bXvnQw0uMaYFl8XXpEeZTRgWEyGSt0emW_-_-60nf7xxRYRp4CsqnsYvTa4myd5ZiHv3DqrlPg4nneceRV-F_N6ZXC9A4ZmL8DWEGdvxrEffrwu0b9KpHtu9dlc0oPm94K5mMKOLTbRWkKwmIv1WCTuTV8zuoq7h1q8pV54E3k_Gu5JKlmiGqyoMQ9yWu4JQ5Oe_AYGC48KNSzj2A',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 1,
                                bottom: 1,
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF22C55E),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 3,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Eleanor',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                              color: palette.titleColor,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'PRESENCEKEEPER PREMIUM',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2.6,
                              color: palette.subtitleColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: palette.dividerColor),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
                        children: [
                          _SidebarNavItem(
                            label: 'Home',
                            icon: Icons.home_rounded,
                            active: widget.activeTab == PostLoginTab.home,
                            palette: palette,
                            onTap: () {
                              if (widget.activeTab == PostLoginTab.home) {
                                Navigator.of(context).pop();
                                return;
                              }
                              _closeThen(widget.onHomeTap);
                            },
                          ),
                          _SidebarNavItem(
                            label: 'Health Insights',
                            icon: Icons.health_and_safety_rounded,
                            active: widget.activeTab == PostLoginTab.health,
                            palette: palette,
                            onTap: () {
                              if (widget.activeTab == PostLoginTab.health) {
                                Navigator.of(context).pop();
                                return;
                              }
                              _closeThen(widget.onHealthTap);
                            },
                          ),
                          _SidebarNavItem(
                            label: 'Memory Vault',
                            icon: Icons.auto_stories_rounded,
                            active: widget.activeTab == PostLoginTab.memory,
                            palette: palette,
                            onTap: () {
                              if (widget.activeTab == PostLoginTab.memory) {
                                Navigator.of(context).pop();
                                return;
                              }
                              _closeThen(widget.onMemoryTap);
                            },
                          ),
                          _SidebarNavItem(
                            label: 'Family Circle',
                            icon: Icons.group_rounded,
                            active: widget.activeTab == PostLoginTab.family,
                            palette: palette,
                            onTap: () {
                              if (widget.activeTab == PostLoginTab.family) {
                                Navigator.of(context).pop();
                                return;
                              }
                              _closeThen(widget.onFamilyTap);
                            },
                          ),
                          _SidebarNavItem(
                            label: 'Safety Net',
                            icon: Icons.security_rounded,
                            palette: palette,
                            onTap: () => _showMessage(
                              'Safety Net is not available yet.',
                            ),
                          ),
                          _SidebarNavItem(
                            label: 'Companion Settings',
                            icon: Icons.settings_rounded,
                            palette: palette,
                            onTap: () => _showMessage(
                              'Companion Settings is not available yet.',
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: palette.dividerColor),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
                      child: Column(
                        children: [
                          _SidebarSectionToggle(
                            palette: palette,
                            expanded: _utilitiesExpanded,
                            onTap: _toggleUtilitiesExpanded,
                          ),
                          const SizedBox(height: 14),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 260),
                            switchInCurve: Curves.easeOutCubic,
                            switchOutCurve: Curves.easeInCubic,
                            transitionBuilder: (child, animation) {
                              return SizeTransition(
                                axisAlignment: -1,
                                sizeFactor: animation,
                                child: FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                              );
                            },
                            child: _utilitiesExpanded
                                ? Column(
                                    key: const ValueKey('utilities-expanded'),
                                    children: [
                                      _SidebarThemeModeTile(
                                        isDarkMode: isDarkMode,
                                        palette: palette,
                                        onTap:
                                            AppThemeController.instance.toggle,
                                      ),
                                      const SizedBox(height: 14),
                                      _SidebarUtilityTile(
                                        icon: Icons.help_outline_rounded,
                                        label: 'Help & Support',
                                        palette: palette,
                                        onTap: () => _showMessage(
                                          'Help & Support is not available yet.',
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      _SidebarUtilityTile(
                                        icon: Icons.logout_rounded,
                                        label: 'Log Out',
                                        palette: palette,
                                        showChevron: false,
                                        onTap: _logOut,
                                      ),
                                      const SizedBox(height: 14),
                                      _SidebarUtilityTile(
                                        icon: Icons.delete_outline_rounded,
                                        label: 'Delete Account',
                                        palette: palette,
                                        destructive: true,
                                        showChevron: false,
                                        onTap: _confirmDeleteAccount,
                                      ),
                                      const SizedBox(height: 18),
                                      AnimatedBuilder(
                                        animation: _pulseController,
                                        builder: (context, child) {
                                          final pulse = _pulseController.value;
                                          return Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              Transform.scale(
                                                scale: 0.94 + (pulse * 0.16),
                                                child: Container(
                                                  height: 58,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(
                                                          0xFFFF5B57,
                                                        ).withValues(
                                                          alpha:
                                                              (1 - pulse) * 0.2,
                                                        ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          22,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                width: double.infinity,
                                                child: ElevatedButton.icon(
                                                  onPressed: () => _showMessage(
                                                    'Emergency SOS is not connected in this demo.',
                                                  ),
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        const Color(0xFFFF4343),
                                                    foregroundColor:
                                                        Colors.white,
                                                    elevation: 10,
                                                    shadowColor: const Color(
                                                      0x4DFF4343,
                                                    ),
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 18,
                                                        ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            22,
                                                          ),
                                                    ),
                                                  ),
                                                  icon: const Icon(
                                                    Icons.star_rounded,
                                                    size: 24,
                                                  ),
                                                  label: const Text(
                                                    'EMERGENCY SOS',
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      letterSpacing: 0.8,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  )
                                : const SizedBox.shrink(
                                    key: ValueKey('utilities-collapsed'),
                                  ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Powered by PresenceKeeper AI - v2.4.0',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.4,
                              color: palette.footerText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SidebarSectionToggle extends StatelessWidget {
  const _SidebarSectionToggle({
    required this.palette,
    required this.expanded,
    required this.onTap,
  });

  final _SidebarPalette palette;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: palette.utilityBackground,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: palette.utilityBorder),
            boxShadow: [
              BoxShadow(
                color: palette.utilityShadow,
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(Icons.tune_rounded, size: 24, color: palette.utilityIcon),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick Controls',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: palette.utilityText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      expanded ? 'Tap to collapse' : 'Tap to expand',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: palette.footerText,
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedRotation(
                turns: expanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                child: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 24,
                  color: palette.footerText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SidebarThemeModeTile extends StatelessWidget {
  const _SidebarThemeModeTile({
    required this.isDarkMode,
    required this.palette,
    required this.onTap,
  });

  final bool isDarkMode;
  final _SidebarPalette palette;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: palette.utilityBackground,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: palette.utilityBorder),
            boxShadow: [
              BoxShadow(
                color: palette.utilityShadow,
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(scale: animation, child: child);
                },
                child: Icon(
                  isDarkMode
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  key: ValueKey<bool>(isDarkMode),
                  size: 24,
                  color: palette.utilityIcon,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dark / Light Mode',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: palette.utilityText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isDarkMode ? 'Currently Dark' : 'Currently Light',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: palette.footerText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 78,
                height: 40,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: palette.toggleTrack,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: palette.toggleBorder),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Icon(
                          Icons.light_mode_rounded,
                          size: 15,
                          color: palette.toggleInactiveIcon,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Icon(
                          Icons.dark_mode_rounded,
                          size: 15,
                          color: palette.toggleInactiveIcon,
                        ),
                      ),
                    ),
                    AnimatedAlign(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      alignment: isDarkMode
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          color: palette.toggleThumb,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: palette.utilityShadow.withValues(
                                alpha: 0.7,
                              ),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          isDarkMode
                              ? Icons.dark_mode_rounded
                              : Icons.light_mode_rounded,
                          size: 18,
                          color: palette.toggleActiveIcon,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SidebarUtilityTile extends StatelessWidget {
  const _SidebarUtilityTile({
    required this.icon,
    required this.label,
    required this.palette,
    required this.onTap,
    this.destructive = false,
    this.showChevron = true,
  });

  final IconData icon;
  final String label;
  final _SidebarPalette palette;
  final VoidCallback onTap;
  final bool destructive;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    final background = destructive
        ? palette.destructiveBackground
        : palette.utilityBackground;
    final border = destructive
        ? palette.destructiveBorder
        : palette.utilityBorder;
    final iconColor = destructive
        ? palette.destructiveColor
        : palette.utilityIcon;
    final textColor = destructive
        ? palette.destructiveColor
        : palette.utilityText;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: border),
            boxShadow: [
              BoxShadow(
                color: palette.utilityShadow,
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, size: 24, color: iconColor),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ),
              if (showChevron)
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: palette.footerText,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SidebarNavItem extends StatelessWidget {
  const _SidebarNavItem({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.palette,
    this.active = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final _SidebarPalette palette;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final background = active ? palette.activeBackground : Colors.transparent;
    final iconColor = active ? palette.activeColor : palette.inactiveIcon;
    final textColor = active ? palette.activeColor : palette.inactiveText;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Ink(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(20),
              boxShadow: active
                  ? [
                      BoxShadow(
                        color: palette.activeShadow,
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              children: [
                Icon(icon, size: 25, color: iconColor),
                const SizedBox(width: 18),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SidebarPalette {
  const _SidebarPalette({
    required this.backdropColor,
    required this.panelStart,
    required this.panelEnd,
    required this.panelBorder,
    required this.panelShadow,
    required this.avatarShadow,
    required this.titleColor,
    required this.subtitleColor,
    required this.dividerColor,
    required this.activeBackground,
    required this.activeColor,
    required this.activeShadow,
    required this.inactiveIcon,
    required this.inactiveText,
    required this.utilityBackground,
    required this.utilityBorder,
    required this.utilityIcon,
    required this.utilityText,
    required this.utilityShadow,
    required this.toggleTrack,
    required this.toggleBorder,
    required this.toggleThumb,
    required this.toggleActiveIcon,
    required this.toggleInactiveIcon,
    required this.destructiveBackground,
    required this.destructiveBorder,
    required this.destructiveColor,
    required this.footerText,
  });

  final Color backdropColor;
  final Color panelStart;
  final Color panelEnd;
  final Color panelBorder;
  final Color panelShadow;
  final Color avatarShadow;
  final Color titleColor;
  final Color subtitleColor;
  final Color dividerColor;
  final Color activeBackground;
  final Color activeColor;
  final Color activeShadow;
  final Color inactiveIcon;
  final Color inactiveText;
  final Color utilityBackground;
  final Color utilityBorder;
  final Color utilityIcon;
  final Color utilityText;
  final Color utilityShadow;
  final Color toggleTrack;
  final Color toggleBorder;
  final Color toggleThumb;
  final Color toggleActiveIcon;
  final Color toggleInactiveIcon;
  final Color destructiveBackground;
  final Color destructiveBorder;
  final Color destructiveColor;
  final Color footerText;

  factory _SidebarPalette.forMode(bool isDark) {
    if (isDark) {
      return const _SidebarPalette(
        backdropColor: Color(0x66131E2A),
        panelStart: Color(0xF01A2430),
        panelEnd: Color(0xEE16202B),
        panelBorder: Color(0x1EFFFFFF),
        panelShadow: Color(0x52061016),
        avatarShadow: Color(0x44000000),
        titleColor: Color(0xFFF5F7FB),
        subtitleColor: Color(0xFF92A58A),
        dividerColor: Color(0x14FFFFFF),
        activeBackground: Color(0xFF25352A),
        activeColor: Color(0xFFA4B596),
        activeShadow: Color(0x18000000),
        inactiveIcon: Color(0xFF91A0B5),
        inactiveText: Color(0xFFE5ECF4),
        utilityBackground: Color(0xFF1D2936),
        utilityBorder: Color(0xFF2A394A),
        utilityIcon: Color(0xFF9FB0C4),
        utilityText: Color(0xFFF0F5FB),
        utilityShadow: Color(0x22000000),
        toggleTrack: Color(0xFF16212D),
        toggleBorder: Color(0xFF314256),
        toggleThumb: Color(0xFFF4F7FB),
        toggleActiveIcon: Color(0xFF24324B),
        toggleInactiveIcon: Color(0xFF71829A),
        destructiveBackground: Color(0x29FF4D4D),
        destructiveBorder: Color(0x44FF7A7A),
        destructiveColor: Color(0xFFFF9090),
        footerText: Color(0xFF7F93AA),
      );
    }

    return const _SidebarPalette(
      backdropColor: Color(0x40131E2A),
      panelStart: Color(0xEEFDFCFA),
      panelEnd: Color(0xEAFBF9F4),
      panelBorder: Color(0x196B7C65),
      panelShadow: Color(0x260F172A),
      avatarShadow: Color(0x260F172A),
      titleColor: Color(0xFF24324B),
      subtitleColor: Color(0xFF8E9C8B),
      dividerColor: Color(0x1F6B7C65),
      activeBackground: Color(0xFFF0F3EA),
      activeColor: Color(0xFF73816A),
      activeShadow: Color(0x08A0AE98),
      inactiveIcon: Color(0xFF64748B),
      inactiveText: Color(0xFF24324B),
      utilityBackground: Color(0xEAFDFDFD),
      utilityBorder: Color(0xE6FFFFFF),
      utilityIcon: Color(0xFF7385A1),
      utilityText: Color(0xFF334155),
      utilityShadow: Color(0x120F172A),
      toggleTrack: Color(0xFFE8EEF4),
      toggleBorder: Color(0xFFDCE4ED),
      toggleThumb: Color(0xFFFFFFFF),
      toggleActiveIcon: Color(0xFF4B6B4F),
      toggleInactiveIcon: Color(0xFF8FA0B5),
      destructiveBackground: Color(0xFFFFF2F2),
      destructiveBorder: Color(0xFFFFD3D3),
      destructiveColor: Color(0xFFE25B5B),
      footerText: Color(0xFF94A3B8),
    );
  }
}

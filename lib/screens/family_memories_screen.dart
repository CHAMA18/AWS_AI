import 'dart:ui';

import 'package:flutter/material.dart';

import '../navigation/presence_page_route.dart';
import '../widgets/presence_sidebar.dart';
import '../widgets/post_login_bottom_nav.dart';
import 'family_health_analytics_screen.dart';
import 'family_messages_screen.dart';
import 'video_call_screen.dart';

class FamilyMemoriesScreen extends StatelessWidget {
  const FamilyMemoriesScreen({super.key});

  void _openHealthAnalytics(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PresencePageRoute<void>(
        child: const FamilyHealthAnalyticsScreen(),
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
        : const Color(0xFFFDFBF7);
    final titleColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF2C3E30);
    final bodyColor = isDark
        ? const Color(0xFF93A3B3)
        : const Color(0xFF5D6B63);
    const primary = Color(0xFF4A5D4E);
    const surfaceTint = Color(0x99FFFFFF);
    const borderTint = Color(0x264A5D4E);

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
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFDFBF7),
                    Color(0xFFF4EEE1),
                  ],
                ),
                border: Border.symmetric(
                  vertical: BorderSide(
                    color: isDark
                        ? const Color(0xFF2B394A)
                        : primary.withValues(alpha: 0.08),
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
                              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
                                decoration: BoxDecoration(
                                  color: background.withValues(alpha: 0.72),
                                  border: Border(
                                    bottom: BorderSide(
                                      color: primary.withValues(alpha: 0.1),
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    _TopIconButton(
                                      icon: Icons.arrow_back_rounded,
                                      onTap: () => Navigator.of(context).pop(),
                                      color: titleColor,
                                    ),
                                    Expanded(
                                      child: Text(
                                        "Eleanor's Memory Vault",
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w600,
                                          color: titleColor,
                                        ),
                                      ),
                                    ),
                                    _TopIconButton(
                                      icon: Icons.search_rounded,
                                      onTap: () {},
                                      color: titleColor,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(18, 20, 18, 226),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Row(
                                    children: [
                                      Expanded(
                                        child: _MemoryStatCard(
                                          value: '47',
                                          label: 'stories preserved',
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: _MemoryStatCard(
                                          value: '12h',
                                          label: 'of wisdom',
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 28),
                                  _SectionHeader(
                                    title: 'Featured Memory',
                                    icon: Icons.workspace_premium_rounded,
                                  ),
                                  const SizedBox(height: 14),
                                  _FeaturedMemoryCard(
                                    titleColor: titleColor,
                                    bodyColor: bodyColor,
                                  ),
                                  const SizedBox(height: 28),
                                  Row(
                                    children: [
                                      Text(
                                        'Collections',
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w600,
                                          color: titleColor,
                                        ),
                                      ),
                                      const Spacer(),
                                      TextButton(
                                        onPressed: () {},
                                        style: TextButton.styleFrom(
                                          foregroundColor: primary,
                                          padding: EdgeInsets.zero,
                                        ),
                                        child: const Text(
                                          'View All',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.8,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  SizedBox(
                                    height: 162,
                                    child: ListView(
                                      scrollDirection: Axis.horizontal,
                                      children: const [
                                        _CollectionCard(
                                          icon: Icons.auto_stories_rounded,
                                          label: 'Life Stories',
                                        ),
                                        SizedBox(width: 12),
                                        _CollectionCard(
                                          icon: Icons.family_restroom_rounded,
                                          label: 'Family History',
                                        ),
                                        SizedBox(width: 12),
                                        _CollectionCard(
                                          icon: Icons.menu_book_rounded,
                                          label: 'Recipes',
                                        ),
                                        SizedBox(width: 12),
                                        _CollectionCard(
                                          icon: Icons.flight_takeoff_rounded,
                                          label: 'Travels',
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 28),
                                  Text(
                                    'Recent Additions',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w600,
                                      color: titleColor,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  const Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          children: [
                                            _RecentMemoryCard(
                                              title: 'Summer at the Lake House',
                                              duration: '8 mins',
                                              imageUrl:
                                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuAHndevzzhnH4n5NofITXiMdBz_ETZnbOdfpbIXAPCkmyrlOX-yAgQvx6NQbX4GEYC2HcjL6v6Rk4kL5vINmi8ouOQ93EVyi0JlnkKTbUtQotwKKg4369TganMWLNLGr9_fQ-NYhc8ClIrVAwia6mngAkGq9BRHEEsS_Hz0FORWbg5bJXfvQnZlbyK1m74oaqER_BfAlRoF4yaYeC48eiaktfF8qS7HZQCNs596fql6p2WtQrdH6VDgeT6RBY1tDcxApOnRdhNxuAs',
                                              aspectRatio: 1,
                                            ),
                                            SizedBox(height: 12),
                                            _RecentMemoryCard(
                                              title: "The Wedding Day",
                                              duration: '22 mins',
                                              imageUrl:
                                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBL76ECWmm28JKQHgqVYSa5W_IgQyB_OKAZjYQVS6JF-SmMNMer7iRwi1E-o708QoISVtZOnlXmZyXbHUMxDf0Doy6gUND3JLLG475VLRh-X-vdcvB-9K1F3-Yq2K4hyKTDSMJqZTb8-n_4bugdfg5AHeOkV3f162PcXRrGDdzBzxixp47KzWYK0UeSTWTzKEjaTaVgqKwkkMbBKabjjdLikqqAlDWEPCpTXpTKPGQylEHmy2Y3cEJqpDnAbOPI4p-bNvOc6H4s7NA',
                                              aspectRatio: 1.6,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            _RecentMemoryCard(
                                              title: 'Cross-country Road Trip',
                                              duration: '15 mins',
                                              imageUrl:
                                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuA22ngH-ObtsyK982YP12xhQ9T-K3yA7cH72sHBiX0WPGwjNh_wkeFTpQu1zOuLGPGu27RvX_W82PelQA0cr5TDISsBIjOnFAxUTDSMM5GOw4RTBS4n9PDWnHv2fpoDCsqDNKkGBrPJlDriO14uJ8g2_mZQYonUi-d1l1o-G31hjv46kb2Kpf-wLtP2gY9hXlilysxuH6VisxAg6HcZ04CXVrYG6jR_Fbei7zwAMxT16jjB2k4LFhJLrW0iCtwCYx9Y51ppGN6to9c',
                                              aspectRatio: 0.78,
                                            ),
                                            SizedBox(height: 12),
                                            _RecentMemoryCard(
                                              title: "Tommy's 5th Birthday",
                                              duration: '5 mins',
                                              imageUrl:
                                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuDwILu_CV4o8LLo6i2oYbezXg4bbpFgtUFHk_fK11BoHUtM4aCZUM5fFVJH06zzDUozOkPcOXszP48Nc_DmOEuo732MbRgotBtv9UQVtKt5XPKxfjDvmd2YR3wZ8qTW8vyUtNz9CYmxhwM9mgJ_gEOamT7sBe0NLC0VfSL25rfNDVTX_Vu94fUPEOoccCRr1KHTfcJZSwm52ayOhBR0JHSzuGnplV2yQcggQyBj3d8Rd4B1lzRC5uCi3RoYtxcYfhCNkLrt1GXTtgU',
                                              aspectRatio: 1,
                                            ),
                                          ],
                                        ),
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
                    left: 16,
                    right: 16,
                    bottom: 112,
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                      decoration: BoxDecoration(
                        color: surfaceTint,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: borderTint),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x120F172A),
                            blurRadius: 18,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: _VaultTabItem(
                              icon: Icons.lock_rounded,
                              label: 'Vault',
                              active: true,
                            ),
                          ),
                          Expanded(
                            child: _VaultTabItem(
                              icon: Icons.folder_open_rounded,
                              label: 'Collections',
                            ),
                          ),
                          Expanded(
                            child: _VaultTabItem(
                              icon: Icons.mic_rounded,
                              label: 'Record',
                            ),
                          ),
                          Expanded(
                            child: _VaultTabItem(
                              icon: Icons.settings_rounded,
                              label: 'Settings',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 14,
                    child: _FamilyMemoriesNav(
                      backgroundColor: background.withValues(alpha: 0.92),
                      titleColor: titleColor,
                      onHomeTap: () => Navigator.of(context).pop(),
                      onHealthTap: () => _openHealthAnalytics(context),
                      onMemoriesTap: () {},
                      onMessagesTap: () => _openMessages(context),
                      onCallTap: () => _openCall(context),
                      onSettingsTap: () {
                        showPresenceSidebar(
                          context,
                          activeTab: PostLoginTab.family,
                          onHomeTap: () =>
                              Navigator.of(context).popUntil((route) => route.isFirst),
                          onHealthTap: () => _openHealthAnalytics(context),
                          onMemoryTap: () {},
                          onFamilyTap: () => Navigator.of(context).pop(),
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

class _TopIconButton extends StatelessWidget {
  const _TopIconButton({
    required this.icon,
    required this.onTap,
    required this.color,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color color;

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
          child: Icon(icon, size: 26, color: color),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF4A5D4E), size: 24),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF2C3E30),
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _MemoryStatCard extends StatelessWidget {
  const _MemoryStatCard({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
      decoration: BoxDecoration(
        color: const Color(0x99FFFFFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x264A5D4E)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0E2C3E30),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF2C3E30),
              fontSize: 38,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFFA3B1A6),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedMemoryCard extends StatelessWidget {
  const _FeaturedMemoryCard({
    required this.titleColor,
    required this.bodyColor,
  });

  final Color titleColor;
  final Color bodyColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0x99FFFFFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x264A5D4E)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0E2C3E30),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: Stack(
              children: [
                ColorFiltered(
                  colorFilter: const ColorFilter.matrix(<double>[
                    0.393, 0.769, 0.189, 0, 0,
                    0.349, 0.686, 0.168, 0, 0,
                    0.272, 0.534, 0.131, 0, 0,
                    0, 0, 0, 1, 0,
                  ]),
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuANOTFzd9BTQXwqiDfPTvZlBcRR_PSUWvyXKM_ku8TNAfhva5LN3GjwMPP6mQ2PEPiwuRycXb33dalu-vRMRiiKXPvricoBPDXYdPV3l20Oba05mtB9DkT8QW7RR3icfUHJOH4ODcYloPOPLCgZTbDeg3uXItLyziHMwSwsabWmqUBKUsG9Yxk4dxf-VLfXMGsLtYxyORt-YCuhkrX30a-S-VaZFWlBuSy5Puov_Y7WqPKtNNj65PTqiblFBKu1600BRJxhSWAWBjo',
                    height: 210,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0x222C3E30),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Center(
                    child: Container(
                      height: 72,
                      width: 72,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        size: 42,
                        color: Color(0xFF2C3E30),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'How I Met Your Father',
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '1950s train station • 12 mins',
                        style: TextStyle(
                          color: bodyColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF2C3E30),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                  child: const Text(
                    'Play',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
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

class _CollectionCard extends StatelessWidget {
  const _CollectionCard({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0x99FFFFFF),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x264A5D4E)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D2C3E30),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: const Color(0x144A5D4E),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 28, color: const Color(0xFF4A5D4E)),
          ),
          const SizedBox(height: 14),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF2C3E30),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentMemoryCard extends StatelessWidget {
  const _RecentMemoryCard({
    required this.title,
    required this.duration,
    required this.imageUrl,
    required this.aspectRatio,
  });

  final String title;
  final String duration;
  final String imageUrl;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0x99FFFFFF),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0x264A5D4E)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D2C3E30),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: AspectRatio(
              aspectRatio: aspectRatio,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ColorFiltered(
                    colorFilter: const ColorFilter.matrix(<double>[
                      0.393, 0.769, 0.189, 0, 0,
                      0.349, 0.686, 0.168, 0, 0,
                      0.272, 0.534, 0.131, 0, 0,
                      0, 0, 0, 1, 0,
                    ]),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: const Color(0x222C3E30),
                      ),
                    ),
                  ),
                  const Center(
                    child: Icon(
                      Icons.play_circle_fill_rounded,
                      size: 42,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF2C3E30),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  duration,
                  style: const TextStyle(
                    color: Color(0xFF4A5D4E),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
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

class _VaultTabItem extends StatelessWidget {
  const _VaultTabItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFF4A5D4E) : const Color(0xFFA3B1A6);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
            decoration: BoxDecoration(
              color: active
                  ? const Color(0x144A5D4E)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Icon(icon, size: 24, color: color),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: active ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _FamilyMemoriesNav extends StatelessWidget {
  const _FamilyMemoriesNav({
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
                  active: true,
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

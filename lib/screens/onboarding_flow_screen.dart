import 'package:flutter/material.dart';

import '../navigation/presence_page_route.dart';
import 'login_screen.dart';
import 'morning_check_in_screen.dart';

class OnboardingFlowScreen extends StatefulWidget {
  const OnboardingFlowScreen({super.key});

  @override
  State<OnboardingFlowScreen> createState() => _OnboardingFlowScreenState();
}

class _OnboardingFlowScreenState extends State<OnboardingFlowScreen> {
  int _currentStep = 0;

  static const _steps = [
    _OnboardingStepData(
      title: "Let's Get Started,\nEleanor",
      highlightedWord: 'Eleanor',
      description:
          "In just a few steps, we'll personalize your companion and connect you with your loved ones.",
      buttonLabel: 'Begin Journey',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuB_DtDkfBCWqhsfDHKtbRWdAJDzfzhiVcJhqhrwGS2ukPtgDdECM2jKO6CQzJhnQrP8rGKnkcXVCKMwwvQWypaY7tI1o5to4HY2WF7wg2M-xgoYzt0ZIX3LIYkXmcXS3l23kIxJlo6iMxgGrccyzAAsMYHoD4M6zRncECcKqaVA_R4m2q0X3oCJQ4TdGNytwa1UInrhc2RfQ9LF2eavctzUkW2z7k2SD0Aw5kNsRVUYgHFIwQZy5Q1K-KhFTNhnjjhQ91pbGzGDQhs',
      badgeTitle: 'Presence AI',
      badgeSubtitle: 'Ready to assist',
    ),
    _OnboardingStepData(
      title: 'Shape Your\nDaily Rhythm',
      highlightedWord: 'Rhythm',
      description:
          'Set the pace for gentle check-ins, health reminders, and moments of reassurance throughout the day.',
      buttonLabel: 'Continue',
      imageUrl:
          'https://images.unsplash.com/photo-1516574187841-cb9cc2ca948b?auto=format&fit=crop&w=1200&q=80',
      badgeTitle: 'Daily Care',
      badgeSubtitle: 'Routines that fit',
    ),
    _OnboardingStepData(
      title: 'Bring Family\nCloser',
      highlightedWord: 'Closer',
      description:
          'Share updates, celebrate milestones, and keep trusted loved ones aligned without overwhelming anyone.',
      buttonLabel: 'Continue',
      imageUrl:
          'https://images.unsplash.com/photo-1511895426328-dc8714191300?auto=format&fit=crop&w=1200&q=80',
      badgeTitle: 'Family Circle',
      badgeSubtitle: 'Everyone in sync',
    ),
    _OnboardingStepData(
      title: 'Your Companion\nIs Ready',
      highlightedWord: 'Ready',
      description:
          'PresenceKeeper is prepared to support calm mornings, safer routines, and stronger family connection.',
      buttonLabel: 'Finish',
      imageUrl:
          'https://images.unsplash.com/photo-1516302752625-fcc3c50ae61f?auto=format&fit=crop&w=1200&q=80',
      badgeTitle: 'All Set',
      badgeSubtitle: 'Step into care',
    ),
  ];

  void _advance() {
    if (_currentStep == _steps.length - 1) {
      Navigator.of(context).pushAndRemoveUntil(
        PresencePageRoute<void>(child: const MorningCheckInScreen()),
        (route) => false,
      );
      return;
    }

    setState(() {
      _currentStep += 1;
    });
  }

  void _goToSignIn() {
    Navigator.of(context).pushAndRemoveUntil(
      PresencePageRoute<void>(
        child: LoginScreen(onBack: () => Navigator.of(context).pop()),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final step = _steps[_currentStep];
    final background = isDark
        ? const Color(0xFF101822)
        : const Color(0xFFF9F7F2);
    final primary = isDark
        ? const Color(0xFF7F9F79)
        : const Color(0xFF4A6741);
    final bodyColor = isDark
        ? const Color(0xFFA9B8C7)
        : const Color(0xFF66768A);
    final badgeText = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF1F2C35);

    return Scaffold(
      backgroundColor: background,
      body: Stack(
        children: [
          Positioned(
            top: -90,
            right: -100,
            child: _AmbientGlow(
              size: 320,
              color: primary.withValues(alpha: isDark ? 0.11 : 0.08),
            ),
          ),
          Positioned(
            bottom: -80,
            left: -90,
            child: _AmbientGlow(
              size: 280,
              color: const Color(0xFFD9E3D6).withValues(
                alpha: isDark ? 0.08 : 0.28,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 22),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.local_florist_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'PresenceKeeper',
                        style: TextStyle(
                          color: primary,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.info_outline_rounded,
                        color: bodyColor.withValues(alpha: 0.72),
                        size: 24,
                      ),
                    ],
                  ),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _HeroCard(
                              imageUrl: step.imageUrl,
                              primary: primary,
                              badgeTitle: step.badgeTitle,
                              badgeSubtitle: step.badgeSubtitle,
                              badgeText: badgeText,
                              isDark: isDark,
                            ),
                            const SizedBox(height: 34),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 420),
                              switchInCurve: Curves.easeOutCubic,
                              switchOutCurve: Curves.easeInCubic,
                              transitionBuilder: (child, animation) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: SlideTransition(
                                    position:
                                        Tween<Offset>(
                                          begin: const Offset(0, 0.06),
                                          end: Offset.zero,
                                        ).animate(animation),
                                    child: child,
                                  ),
                                );
                              },
                              child: Column(
                                key: ValueKey<int>(_currentStep),
                                children: [
                                  _OnboardingTitle(
                                    title: step.title,
                                    highlightedWord: step.highlightedWord,
                                    primary: primary,
                                    isDark: isDark,
                                  ),
                                  const SizedBox(height: 16),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    child: Text(
                                      step.description,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 17,
                                        height: 1.6,
                                        color: bodyColor,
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
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 380),
                    child: Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _advance,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primary,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 64),
                              elevation: 14,
                              shadowColor: primary.withValues(alpha: 0.24),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  step.buttonLabel,
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Icon(Icons.arrow_forward_rounded, size: 22),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text.rich(
                          TextSpan(
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: bodyColor,
                            ),
                            children: [
                              const TextSpan(text: 'Already have an account? '),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: GestureDetector(
                                  onTap: _goToSignIn,
                                  child: Text(
                                    'Sign In',
                                    style: TextStyle(
                                      color: primary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _steps.length,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 240),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 6,
                              width: index == _currentStep ? 30 : 8,
                              decoration: BoxDecoration(
                                color: index == _currentStep
                                    ? primary
                                    : primary.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(999),
                              ),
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
        ],
      ),
    );
  }
}

class _OnboardingTitle extends StatelessWidget {
  const _OnboardingTitle({
    required this.title,
    required this.highlightedWord,
    required this.primary,
    required this.isDark,
  });

  final String title;
  final String highlightedWord;
  final Color primary;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final titleColor = isDark
        ? const Color(0xFFF8FBFF)
        : const Color(0xFF1C2736);
    final sections = title.split(highlightedWord);

    return Text.rich(
      TextSpan(
        style: TextStyle(
          fontSize: 38,
          height: 1.14,
          fontWeight: FontWeight.w600,
          color: titleColor,
        ),
        children: [
          TextSpan(text: sections.first),
          TextSpan(
            text: highlightedWord,
            style: TextStyle(
              color: primary,
              fontStyle: FontStyle.italic,
            ),
          ),
          if (sections.length > 1) TextSpan(text: sections.last),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.imageUrl,
    required this.primary,
    required this.badgeTitle,
    required this.badgeSubtitle,
    required this.badgeText,
    required this.isDark,
  });

  final String imageUrl;
  final Color primary;
  final String badgeTitle;
  final String badgeSubtitle;
  final Color badgeText;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Transform.rotate(
              angle: 0.06,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: primary.withValues(alpha: 0.1),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Transform.rotate(
              angle: -0.04,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: const Color(0xFFD9E3D6).withValues(alpha: 0.34),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(imageUrl, fit: BoxFit.cover),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.24),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: -10,
            bottom: -18,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: (isDark ? const Color(0xCC162230) : Colors.white)
                    .withValues(alpha: isDark ? 0.72 : 0.62),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withValues(alpha: isDark ? 0.14 : 0.38),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.18 : 0.08),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: primary.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      color: primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        badgeTitle.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.6,
                          color: primary.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        badgeSubtitle,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: badgeText,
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
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  const _AmbientGlow({required this.size, required this.color});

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
              spreadRadius: 30,
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingStepData {
  const _OnboardingStepData({
    required this.title,
    required this.highlightedWord,
    required this.description,
    required this.buttonLabel,
    required this.imageUrl,
    required this.badgeTitle,
    required this.badgeSubtitle,
  });

  final String title;
  final String highlightedWord;
  final String description;
  final String buttonLabel;
  final String imageUrl;
  final String badgeTitle;
  final String badgeSubtitle;
}

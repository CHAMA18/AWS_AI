import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../navigation/presence_page_route.dart';
import '../widgets/auth_text_field.dart';
import 'login_screen.dart';
import 'onboarding_flow_screen.dart';

enum _RegistrationAudience { elder, family }

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  _RegistrationAudience _selectedAudience = _RegistrationAudience.elder;
  bool _acceptedTerms = false;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _selectAudience(_RegistrationAudience audience) {
    if (_selectedAudience == audience) {
      return;
    }
    setState(() {
      _selectedAudience = audience;
      _errorMessage = null;
    });
  }

  String get _selectedRole => switch (_selectedAudience) {
    _RegistrationAudience.elder => 'elder',
    _RegistrationAudience.family => 'family',
  };

  Future<void> _writeUserProfile(User user, {String? fullName}) {
    final name = (fullName ?? user.displayName ?? '').trim();
    return FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'email': user.email,
      'fullName': name,
      'role': _selectedRole,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      'lastLoginAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> _goToOnboarding() async {
    if (!mounted) {
      return;
    }
    await Navigator.of(context).pushReplacement(
      PresencePageRoute<void>(child: const OnboardingFlowScreen()),
    );
  }

  Future<void> _enterDemoMode() {
    return _goToOnboarding();
  }

  String _mapAuthError(FirebaseAuthException error) {
    switch (error.code) {
      case 'email-already-in-use':
        return 'That email is already in use. Sign in instead or use another address.';
      case 'invalid-email':
        return 'That email address is not valid.';
      case 'weak-password':
        return 'Use a stronger password with at least 6 characters.';
      case 'operation-not-allowed':
        return 'This sign-up method is not enabled in Firebase yet.';
      case 'popup-closed-by-user':
        return 'Google sign-in was closed before completion.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with a different sign-in method.';
      case 'network-request-failed':
        return 'A network issue interrupted sign up. Try again.';
      default:
        return error.message ?? 'Authentication failed. Please try again.';
    }
  }

  bool _validateForm() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = 'Enter your full name, email address, and password.';
      });
      return false;
    }

    if (!_acceptedTerms) {
      setState(() {
        _errorMessage =
            'Please agree to the Terms of Service and Privacy Policy first.';
      });
      return false;
    }

    return true;
  }

  Future<void> _handleEmailRegistration() async {
    if (!_validateForm()) {
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );
      final user = credential.user;
      if (user == null) {
        throw FirebaseAuthException(
          code: 'user-not-found',
          message: 'No authenticated user was returned.',
        );
      }

      await user.updateDisplayName(_nameController.text.trim());
      await _writeUserProfile(user, fullName: _nameController.text.trim());
      await _goToOnboarding();
    } on FirebaseAuthException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = _mapAuthError(error);
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = 'Something went wrong while creating the account.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Future<void> _handleGoogleRegistration() async {
    if (!_acceptedTerms) {
      setState(() {
        _errorMessage =
            'Please agree to the Terms of Service and Privacy Policy first.';
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      UserCredential credential;
      if (kIsWeb) {
        credential = await FirebaseAuth.instance.signInWithPopup(
          GoogleAuthProvider(),
        );
      } else {
        final googleUser = await GoogleSignIn().signIn();
        if (googleUser == null) {
          setState(() {
            _isSubmitting = false;
          });
          return;
        }

        final googleAuth = await googleUser.authentication;
        final authCredential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        credential = await FirebaseAuth.instance.signInWithCredential(
          authCredential,
        );
      }

      final user = credential.user;
      if (user == null) {
        throw FirebaseAuthException(
          code: 'user-not-found',
          message: 'No authenticated user was returned.',
        );
      }

      await _writeUserProfile(
        user,
        fullName: _nameController.text.trim().isEmpty
            ? null
            : _nameController.text.trim(),
      );
      await _goToOnboarding();
    } on FirebaseAuthException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = _mapAuthError(error);
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = 'Google sign-up failed. Please try again.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFFBF7F1);
    final surface = isDark ? const Color(0xFF162230) : background;
    final shellShadow = isDark
        ? const Color(0x2E000000)
        : const Color(0x0A23374A);
    final titleColor = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF14213A);
    final bodyColor = isDark
        ? const Color(0xFF9BAABB)
        : const Color(0xFF607085);

    final audienceCopy = switch (_selectedAudience) {
      _RegistrationAudience.elder => (
          headline: 'Create Elder Account',
          subhead:
              'Set up a calm, guided companion experience for daily care and reassurance.',
          badge: 'ELDER SETUP',
          support: 'Made for clarity, confidence, and daily wellbeing.',
          nameHint: 'Elizabeth Sterling',
          emailHint: 'elder@example.com',
          action: 'Create Elder Account',
          google: 'Sign up Elder with Google',
        ),
      _RegistrationAudience.family => (
          headline: 'Create Family Account',
          subhead:
              'Join the care circle to coordinate updates, calls, and support from anywhere.',
          badge: 'FAMILY SETUP',
          support:
              'Built for loved ones who coordinate, respond, and stay close.',
          nameHint: 'Sarah Sterling',
          emailHint: 'family@example.com',
          action: 'Create Family Account',
          google: 'Sign up Family with Google',
        ),
    };

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 26),
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 26, 24, 30),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: [
                    BoxShadow(
                      color: shellShadow,
                      blurRadius: 30,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _BrandHeader(),
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: isDark
                              ? const [Color(0xFF182534), Color(0xFF111A23)]
                              : const [Color(0xFFF6FBF5), Color(0xFFE9F1E6)],
                        ),
                        border: Border.all(
                          color: const Color(0xFF5A7D59).withValues(
                            alpha: isDark ? 0.28 : 0.18,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: const Color(0xFF5A7D59),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Icon(
                              _selectedAudience == _RegistrationAudience.elder
                                  ? Icons.self_improvement_rounded
                                  : Icons.groups_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  audienceCopy.badge,
                                  style: const TextStyle(
                                    color: Color(0xFF557453),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.8,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  audienceCopy.support,
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.4,
                                    fontWeight: FontWeight.w600,
                                    color: titleColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: _AudienceCard(
                            label: 'Elder',
                            description: 'Companion, check-ins, and routines',
                            icon: Icons.favorite_outline_rounded,
                            selected:
                                _selectedAudience ==
                                _RegistrationAudience.elder,
                            onTap: _isSubmitting
                                ? null
                                : () => _selectAudience(
                                      _RegistrationAudience.elder,
                                    ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _AudienceCard(
                            label: 'Family',
                            description: 'Support, coordination, and updates',
                            icon: Icons.family_restroom_rounded,
                            selected:
                                _selectedAudience ==
                                _RegistrationAudience.family,
                            onTap: _isSubmitting
                                ? null
                                : () => _selectAudience(
                                      _RegistrationAudience.family,
                                    ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      child: Column(
                        key: ValueKey(_selectedAudience),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            audienceCopy.headline,
                            style: TextStyle(
                              fontSize: 34,
                              height: 1.08,
                              fontWeight: FontWeight.w700,
                              color: titleColor,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            audienceCopy.subhead,
                            style: TextStyle(
                              fontSize: 18,
                              height: 1.55,
                              color: bodyColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 42),
                    _FieldBlock(
                      label: 'Full Name',
                      hintText: audienceCopy.nameHint,
                      icon: Icons.person_rounded,
                      controller: _nameController,
                      enabled: !_isSubmitting,
                      textCapitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: 28),
                    _FieldBlock(
                      label: 'Email Address',
                      hintText: audienceCopy.emailHint,
                      icon: Icons.alternate_email_rounded,
                      controller: _emailController,
                      enabled: !_isSubmitting,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 28),
                    _FieldBlock(
                      label: 'Password',
                      hintText: '********',
                      icon: Icons.lock_outline_rounded,
                      controller: _passwordController,
                      enabled: !_isSubmitting,
                      obscureText: true,
                      onSubmitted: (_) => _handleEmailRegistration(),
                    ),
                    const SizedBox(height: 28),
                    _TermsRow(
                      audience: _selectedAudience,
                      accepted: _acceptedTerms,
                      enabled: !_isSubmitting,
                      onTap: () {
                        setState(() {
                          _acceptedTerms = !_acceptedTerms;
                          _errorMessage = null;
                        });
                      },
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 18),
                      _AuthErrorBanner(message: _errorMessage!),
                    ],
                    const SizedBox(height: 38),
                    _PrimaryButton(
                      label: audienceCopy.action,
                      isLoading: _isSubmitting,
                      onPressed: _isSubmitting ? null : _handleEmailRegistration,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _isSubmitting ? null : _enterDemoMode,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 58),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          side: const BorderSide(
                            color: Color(0x665A7D59),
                          ),
                          foregroundColor: const Color(0xFF557453),
                          backgroundColor: const Color(0x0F5A7D59),
                        ),
                        child: const Text(
                          'Demo Mode',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 36),
                    const _DividerLabel(),
                    const SizedBox(height: 36),
                    _GoogleButton(
                      label: audienceCopy.google,
                      onPressed: _isSubmitting ? null : _handleGoogleRegistration,
                    ),
                    const SizedBox(height: 44),
                    Center(
                      child: _SignInPrompt(
                        onTap: _isSubmitting
                            ? null
                            : () {
                                Navigator.of(context).push(
                                  PresencePageRoute<void>(
                                    child: LoginScreen(
                                      onBack: () => Navigator.of(context).pop(),
                                    ),
                                  ),
                                );
                              },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Container(
          height: 52,
          width: 52,
          decoration: BoxDecoration(
            color: const Color(0xFF5A7D59),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(
                  0xFF5A7D59,
                ).withValues(alpha: isDark ? 0.18 : 0.12),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(Icons.auto_awesome, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 14),
        Text(
          'PresenceKeeper',
          style: TextStyle(
            color: isDark ? const Color(0xFF9EB59A) : const Color(0xFF557453),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _AudienceCard extends StatelessWidget {
  const _AudienceCard({
    required this.label,
    required this.description,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String description;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const primary = Color(0xFF5A7D59);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
          decoration: BoxDecoration(
            color: selected
                ? primary.withValues(alpha: isDark ? 0.22 : 0.12)
                : (isDark ? const Color(0xFF162230) : Colors.white),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: selected
                  ? primary
                  : (isDark
                        ? const Color(0xFF2C3A4B)
                        : const Color(0xFFD8E1EC)),
              width: selected ? 1.6 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: selected
                    ? primary.withValues(alpha: 0.12)
                    : const Color(0x120F172A),
                blurRadius: selected ? 22 : 10,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: selected
                      ? primary
                      : primary.withValues(alpha: isDark ? 0.22 : 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: selected ? Colors.white : primary,
                  size: 20,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: isDark
                      ? const Color(0xFFF1F5FB)
                      : const Color(0xFF1E2B36),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: isDark
                      ? const Color(0xFF8EA0B3)
                      : const Color(0xFF6E7F92),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldBlock extends StatelessWidget {
  const _FieldBlock({
    required this.label,
    required this.hintText,
    required this.icon,
    this.controller,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.enabled = true,
    this.onSubmitted,
  });

  final String label;
  final String hintText;
  final IconData icon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final bool obscureText;
  final bool enabled;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AuthTextField(
      label: label,
      hintText: hintText,
      icon: icon,
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      textInputAction: obscureText
          ? TextInputAction.done
          : TextInputAction.next,
      autofillHints: [
        if (label == 'Full Name') AutofillHints.name,
        if (label == 'Email Address') AutofillHints.email,
        if (label == 'Password') AutofillHints.newPassword,
      ],
      obscureText: obscureText,
      enabled: enabled,
      onSubmitted: onSubmitted,
      height: 48,
      radius: 22,
      labelSpacing: 12,
      horizontalPadding: 14,
      iconBadgeSize: 30,
      iconSize: 18,
      focusTint: const Color(0xFF557453),
      labelStyle: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: isDark ? const Color(0xFFF1F5FB) : const Color(0xFF1B2944),
      ),
      textStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: isDark ? const Color(0xFFF1F5FB) : const Color(0xFF24354A),
      ),
      hintStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: isDark ? const Color(0xFF7F90A4) : const Color(0xFF91A2B8),
      ),
    );
  }
}

class _TermsRow extends StatelessWidget {
  const _TermsRow({
    required this.audience,
    required this.accepted,
    required this.enabled,
    required this.onTap,
  });

  final _RegistrationAudience audience;
  final bool accepted;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tail = switch (audience) {
      _RegistrationAudience.elder =>
        ' for creating an elder companion account.',
      _RegistrationAudience.family =>
        ' for creating a family support account.',
    };

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 28,
                width: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accepted
                        ? const Color(0xFF557453)
                        : isDark
                        ? const Color(0xFF344556)
                        : const Color(0xFFC6D3E3),
                    width: 1.6,
                  ),
                  color: accepted
                      ? const Color(0xFF557453)
                      : (isDark ? const Color(0xFF162230) : Colors.white),
                ),
                child: accepted
                    ? const Icon(Icons.check_rounded, color: Colors.white, size: 18)
                    : null,
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 17,
                      height: 1.45,
                      color: isDark
                          ? const Color(0xFF9BAABB)
                          : const Color(0xFF4F6278),
                    ),
                    children: [
                      const TextSpan(text: 'I agree to the '),
                      const TextSpan(
                        text: 'Terms of Service',
                        style: TextStyle(color: Color(0xFF557453)),
                      ),
                      const TextSpan(text: ' and '),
                      const TextSpan(
                        text: 'Privacy Policy',
                        style: TextStyle(color: Color(0xFF557453)),
                      ),
                      TextSpan(text: tail),
                    ],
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

class _AuthErrorBanner extends StatelessWidget {
  const _AuthErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A1820) : const Color(0xFFFFF3F2),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? const Color(0xFF6B2D3A) : const Color(0xFFF6C7C3),
        ),
      ),
      child: Text(
        message,
        style: TextStyle(
          fontSize: 14,
          height: 1.45,
          fontWeight: FontWeight.w600,
          color: isDark ? const Color(0xFFFFD5D1) : const Color(0xFF9F3A32),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  final String label;
  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF5A7D59),
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 76),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          elevation: 10,
          shadowColor: const Color(
            0xFF5A7D59,
          ).withValues(alpha: isDark ? 0.26 : 0.14),
          disabledBackgroundColor: const Color(0xFF5A7D59).withValues(alpha: 0.55),
        ),
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.6,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Icon(Icons.arrow_forward, size: 28),
                ],
              ),
      ),
    );
  }
}

class _DividerLabel extends StatelessWidget {
  const _DividerLabel();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Expanded(
          child: Divider(
            color: isDark ? const Color(0xFF2C3A4B) : const Color(0xFFDCE4EF),
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Text(
            'Or continue with',
            style: TextStyle(
              fontSize: 16,
              color: isDark ? const Color(0xFF7F90A4) : const Color(0xFF91A1B8),
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: isDark ? const Color(0xFF2C3A4B) : const Color(0xFFDCE4EF),
            thickness: 1,
          ),
        ),
      ],
    );
  }
}

class _GoogleButton extends StatelessWidget {
  const _GoogleButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 92),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        side: BorderSide(
          color: isDark ? const Color(0xFF2C3A4B) : const Color(0xFFD8E1EC),
        ),
        backgroundColor: isDark ? const Color(0xFF162230) : Colors.white,
        foregroundColor: isDark
            ? const Color(0xFFF1F5FB)
            : const Color(0xFF1E2B43),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const _GoogleMark(),
          const SizedBox(width: 20),
          Text(
            label,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class _GoogleMark extends StatelessWidget {
  const _GoogleMark();

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return const SweepGradient(
          colors: [
            Color(0xFF4285F4),
            Color(0xFF34A853),
            Color(0xFFFBBC05),
            Color(0xFFEA4335),
            Color(0xFF4285F4),
          ],
        ).createShader(bounds);
      },
      child: const Text(
        'G',
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _SignInPrompt extends StatelessWidget {
  const _SignInPrompt({required this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text.rich(
        TextSpan(
          style: TextStyle(
            fontSize: 18,
            color: isDark ? const Color(0xFF9BAABB) : const Color(0xFF556880),
          ),
          children: const [
            TextSpan(text: 'Already have an account? '),
            TextSpan(
              text: 'Sign In',
              style: TextStyle(
                color: Color(0xFF557453),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

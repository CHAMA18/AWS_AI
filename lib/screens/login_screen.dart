import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../navigation/presence_page_route.dart';
import '../widgets/auth_text_field.dart';
import 'create_account_screen.dart';
import 'family_bridge_screen.dart';
import 'morning_check_in_screen.dart';

enum _LoginAudience { elder, family }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  _LoginAudience _selectedAudience = _LoginAudience.elder;
  bool _isSigningIn = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _selectAudience(_LoginAudience audience) {
    if (_selectedAudience == audience) {
      return;
    }
    setState(() {
      _selectedAudience = audience;
      _errorMessage = null;
    });
  }

  String get _selectedRole => switch (_selectedAudience) {
    _LoginAudience.elder => 'elder',
    _LoginAudience.family => 'family',
  };

  Widget get _selectedDestination => switch (_selectedAudience) {
    _LoginAudience.elder => const MorningCheckInScreen(),
    _LoginAudience.family => const FamilyBridgeScreen(),
  };

  void _enterDemoMode() {
    Navigator.of(context).pushReplacement(
      PresencePageRoute<void>(child: _selectedDestination),
    );
  }

  String _mapAuthError(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-email':
        return 'That email address is not valid.';
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'The email or password is incorrect.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait a moment and try again.';
      case 'network-request-failed':
        return 'A network issue interrupted sign in. Try again.';
      default:
        return error.message ?? 'Sign in failed. Please try again.';
    }
  }

  Future<String?> _readStoredRole(String uid) async {
    final usersDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get();
    final role = usersDoc.data()?['role'];
    if (role is String && role.trim().isNotEmpty) {
      return role.trim().toLowerCase();
    }
    return null;
  }

  Future<void> _persistUserMetadata(User user) {
    return FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'email': user.email,
      'role': _selectedRole,
      'lastLoginAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> _handlePasswordReset() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      setState(() {
        _errorMessage = 'Enter your email address first to reset your password.';
      });
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Password reset email sent to $email')),
      );
    } on FirebaseAuthException catch (error) {
      setState(() {
        _errorMessage = _mapAuthError(error);
      });
    }
  }

  Future<void> _handleSignIn() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = 'Enter both your email address and password.';
      });
      return;
    }

    setState(() {
      _isSigningIn = true;
      _errorMessage = null;
    });

    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw FirebaseAuthException(
          code: 'user-not-found',
          message: 'No authenticated user was returned.',
        );
      }

      final storedRole = await _readStoredRole(user.uid);
      if (storedRole != null && storedRole != _selectedRole) {
        await FirebaseAuth.instance.signOut();
        if (!mounted) {
          return;
        }
        setState(() {
          _isSigningIn = false;
          _errorMessage =
              'This account is registered as ${storedRole == 'elder' ? 'Elder' : 'Family'}. Switch roles and try again.';
        });
        return;
      }

      await _persistUserMetadata(user);

      if (!mounted) {
        return;
      }

      Navigator.of(context).pushReplacement(
        PresencePageRoute<void>(child: _selectedDestination),
      );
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
        _errorMessage = 'Something went wrong while signing in.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSigningIn = false;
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
    final surface = isDark ? const Color(0xFF162230) : Colors.white;
    final divider = isDark ? const Color(0xFF2B394A) : const Color(0xFFE1E7EE);
    final muted = isDark ? const Color(0xFF8EA0B3) : const Color(0xFF8B9CAF);
    final bodyInk = isDark ? const Color(0xFF9BAABB) : const Color(0xFF607085);
    final outlineText = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF2A3A48);
    final border = isDark ? const Color(0xFF2C3A4B) : const Color(0xFFDFE6EE);
    const primary = Color(0xFF4B6B4F);

    final audienceCopy = switch (_selectedAudience) {
      _LoginAudience.elder => (
          headline: 'Welcome Back',
          subhead: 'Return to your calm care dashboard and daily companion.',
          badge: 'ELDER ACCESS',
          support: 'Simple, steady guidance designed for the elder experience.',
          emailHint: 'elder@example.com',
          action: 'Sign In as Elder',
          google: 'Continue with Google',
        ),
      _LoginAudience.family => (
          headline: 'Family Sign In',
          subhead: 'Step into your family bridge and stay close in real time.',
          badge: 'FAMILY ACCESS',
          support: 'Check in, coordinate care, and connect with loved ones.',
          emailHint: 'family@example.com',
          action: 'Sign In as Family',
          google: 'Continue with Google',
        ),
    };

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: _isSigningIn ? null : widget.onBack,
                    icon: const Icon(
                      Icons.arrow_back,
                      color: primary,
                      size: 28,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 46,
                    width: 46,
                    decoration: BoxDecoration(
                      color: primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: primary.withValues(
                            alpha: isDark ? 0.18 : 0.12,
                          ),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.shield,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 44),
                ],
              ),
            ),
            const Text(
              'PresenceKeeper',
              style: TextStyle(
                color: primary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.network(
                            'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=1200&q=80',
                            height: 206,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  const Color(0xFF0F172A).withValues(
                                    alpha: isDark ? 0.28 : 0.16,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 16,
                          right: 16,
                          bottom: 16,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: (isDark
                                      ? const Color(0xFF172230)
                                      : Colors.white)
                                  .withValues(alpha: isDark ? 0.68 : 0.86),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: Colors.white.withValues(
                                  alpha: isDark ? 0.12 : 0.55,
                                ),
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x330F172A),
                                  blurRadius: 24,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 44,
                                  width: 44,
                                  decoration: BoxDecoration(
                                    color: primary.withValues(alpha: 0.14),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    _selectedAudience == _LoginAudience.elder
                                        ? Icons.self_improvement_rounded
                                        : Icons.groups_rounded,
                                    color: primary,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        audienceCopy.badge,
                                        style: const TextStyle(
                                          color: primary,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 1.8,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        audienceCopy.support,
                                        style: TextStyle(
                                          fontSize: 13,
                                          height: 1.4,
                                          fontWeight: FontWeight.w600,
                                          color: outlineText,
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
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: _AudienceCard(
                            label: 'Elder',
                            description: 'Daily companion and check-ins',
                            icon: Icons.favorite_outline_rounded,
                            selected: _selectedAudience == _LoginAudience.elder,
                            onTap: _isSigningIn
                                ? null
                                : () => _selectAudience(_LoginAudience.elder),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _AudienceCard(
                            label: 'Family',
                            description: 'Updates, calls, and coordination',
                            icon: Icons.family_restroom_rounded,
                            selected:
                                _selectedAudience == _LoginAudience.family,
                            onTap: _isSigningIn
                                ? null
                                : () => _selectAudience(_LoginAudience.family),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      child: Column(
                        key: ValueKey(_selectedAudience),
                        children: [
                          Text(
                            audienceCopy.headline,
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? const Color(0xFFF1F5FB)
                                  : const Color(0xFF1E2B36),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            audienceCopy.subhead,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16, color: bodyInk),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    _OutlineField(
                      label: 'Email Address',
                      hintText: audienceCopy.emailHint,
                      icon: Icons.mail_outline_rounded,
                      labelColor: primary,
                      keyboardType: TextInputType.emailAddress,
                      controller: _emailController,
                      enabled: !_isSigningIn,
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Password',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: primary,
                          ),
                        ),
                        TextButton(
                          onPressed: _isSigningIn ? null : _handlePasswordReset,
                          style: TextButton.styleFrom(
                            foregroundColor: primary,
                            padding: EdgeInsets.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _OutlineField(
                      label: '',
                      hintText: '********',
                      icon: Icons.lock_outline_rounded,
                      showEye: true,
                      controller: _passwordController,
                      enabled: !_isSigningIn,
                      onSubmitted: (_) => _handleSignIn(),
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 16),
                      _AuthErrorBanner(message: _errorMessage!),
                    ],
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isSigningIn ? null : _handleSignIn,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 56),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                          elevation: 10,
                          shadowColor: primary.withValues(alpha: 0.24),
                          disabledBackgroundColor: primary.withValues(
                            alpha: 0.55,
                          ),
                        ),
                        child: _isSigningIn
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.4,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : Text(
                                audienceCopy.action,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _isSigningIn ? null : _enterDemoMode,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                          side: BorderSide(
                            color: primary.withValues(alpha: 0.36),
                          ),
                          foregroundColor: primary,
                          backgroundColor: primary.withValues(alpha: 0.04),
                        ),
                        child: Text(
                          'Demo Mode',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(child: Divider(color: divider)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'OR',
                            style: TextStyle(
                              color: muted,
                              fontSize: 12,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: divider)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 54),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                        side: BorderSide(color: border),
                        backgroundColor: surface,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const _GoogleMark(),
                          const SizedBox(width: 10),
                          Text(
                            audienceCopy.google,
                            style: TextStyle(fontSize: 16, color: outlineText),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    TextButton(
                      onPressed: _isSigningIn
                          ? null
                          : () {
                              Navigator.of(context).push(
                                PresencePageRoute<void>(
                                  child: const CreateAccountScreen(),
                                ),
                              );
                            },
                      style: TextButton.styleFrom(
                        foregroundColor: primary,
                        padding: EdgeInsets.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: RichText(
                        text: TextSpan(
                          text: 'New to PresenceKeeper? ',
                          style: TextStyle(color: muted, fontSize: 14),
                          children: const [
                            TextSpan(
                              text: 'Create an account',
                              style: TextStyle(
                                color: primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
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
    const primary = Color(0xFF4B6B4F);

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
                ? primary.withValues(alpha: isDark ? 0.2 : 0.12)
                : (isDark ? const Color(0xFF162230) : Colors.white),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: selected
                  ? primary
                  : (isDark
                        ? const Color(0xFF2C3A4B)
                        : const Color(0xFFDFE6EE)),
              width: selected ? 1.6 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: selected
                    ? primary.withValues(alpha: 0.12)
                    : const Color(0x120F172A),
                blurRadius: selected ? 24 : 12,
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

class _OutlineField extends StatelessWidget {
  const _OutlineField({
    required this.label,
    required this.hintText,
    required this.icon,
    this.controller,
    this.labelColor,
    this.showEye = false,
    this.keyboardType,
    this.enabled = true,
    this.onSubmitted,
  });

  final String label;
  final String hintText;
  final IconData icon;
  final TextEditingController? controller;
  final Color? labelColor;
  final bool showEye;
  final TextInputType? keyboardType;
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
      textInputAction: showEye ? TextInputAction.done : TextInputAction.next,
      autofillHints: [
        if (label == 'Email Address') AutofillHints.email,
        if (showEye) AutofillHints.password,
      ],
      obscureText: showEye,
      enabled: enabled,
      onSubmitted: onSubmitted,
      height: 68,
      radius: 999,
      labelSpacing: 10,
      horizontalPadding: 16,
      iconBadgeSize: 38,
      iconSize: 20,
      focusTint: const Color(0xFF4B6B4F),
      labelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color:
            labelColor ??
            (isDark ? const Color(0xFFF1F5FB) : const Color(0xFF2A3A48)),
      ),
      textStyle: TextStyle(
        color: isDark ? const Color(0xFFF1F5FB) : const Color(0xFF2A3A48),
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      hintStyle: TextStyle(
        color: isDark ? const Color(0xFF7F90A4) : const Color(0xFF90A1B6),
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _GoogleMark extends StatelessWidget {
  const _GoogleMark();

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
        children: [
          TextSpan(text: 'G', style: TextStyle(color: Color(0xFF4285F4))),
        ],
      ),
    );
  }
}

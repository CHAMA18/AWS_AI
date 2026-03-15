import 'package:flutter/material.dart';
import '../widgets/auth_text_field.dart';
import 'morning_check_in_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF111A23)
        : const Color(0xFFFBF7F1);
    final surface = isDark ? const Color(0xFF162230) : Colors.white;
    final divider = isDark ? const Color(0xFF2B394A) : const Color(0xFFE1E7EE);
    final muted = isDark ? const Color(0xFF8EA0B3) : const Color(0xFF8B9CAF);
    const primary = Color(0xFF4B6B4F);
    final bodyInk = isDark ? const Color(0xFF9BAABB) : const Color(0xFF607085);
    final outlineText = isDark
        ? const Color(0xFFF1F5FB)
        : const Color(0xFF2A3A48);
    final border = isDark ? const Color(0xFF2C3A4B) : const Color(0xFFDFE6EE);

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
                    onPressed: onBack,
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
                    ClipRRect(
                      borderRadius: BorderRadius.circular(26),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=1200&q=80',
                        height: 196,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 26),
                    Text(
                      'Welcome Back',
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
                      'Sign in to your care dashboard',
                      style: TextStyle(fontSize: 16, color: bodyInk),
                    ),
                    const SizedBox(height: 26),
                    _OutlineField(
                      label: 'Email Address',
                      hintText: 'name@example.com',
                      icon: Icons.mail_outline_rounded,
                      labelColor: primary,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Password',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: primary,
                          ),
                        ),
                        Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const _OutlineField(
                      label: '',
                      hintText: '••••••••',
                      icon: Icons.lock_outline_rounded,
                      showEye: true,
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => const MorningCheckInScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 54),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                          elevation: 6,
                          shadowColor: primary.withValues(alpha: 0.24),
                        ),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(child: Divider(color: divider)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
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
                          _GoogleMark(),
                          SizedBox(width: 10),
                          Text(
                            'Continue with Google',
                            style: TextStyle(fontSize: 16, color: outlineText),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    RichText(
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

class _OutlineField extends StatelessWidget {
  const _OutlineField({
    required this.label,
    required this.hintText,
    required this.icon,
    this.labelColor,
    this.showEye = false,
    this.keyboardType,
  });

  final String label;
  final String hintText;
  final IconData icon;
  final Color? labelColor;
  final bool showEye;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AuthTextField(
      label: label,
      hintText: hintText,
      icon: icon,
      keyboardType: keyboardType,
      textInputAction: showEye ? TextInputAction.done : TextInputAction.next,
      autofillHints: [
        if (label == 'Email Address') AutofillHints.email,
        if (showEye) AutofillHints.password,
      ],
      obscureText: showEye,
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
    return Container(
      height: 20,
      width: 20,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: Center(
        child: Text(
          'G',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color(0xFF4285F4),
          ),
        ),
      ),
    );
  }
}

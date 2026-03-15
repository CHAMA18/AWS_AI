import 'package:flutter/material.dart';
import '../widgets/auth_text_field.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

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
                      offset: Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _BrandHeader(),
                    const SizedBox(height: 34),
                    Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 34,
                        height: 1.08,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Join a community built on warmth and\nconnection.',
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.55,
                        color: bodyColor,
                      ),
                    ),
                    const SizedBox(height: 46),
                    const _FieldBlock(
                      label: 'Full Name',
                      hintText: 'Elizabeth Sterling',
                      icon: Icons.person_rounded,
                      textCapitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: 28),
                    const _FieldBlock(
                      label: 'Email Address',
                      hintText: 'elizabeth@example.com',
                      icon: Icons.alternate_email_rounded,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 28),
                    const _FieldBlock(
                      label: 'Password',
                      hintText: '••••••••',
                      icon: Icons.lock_outline_rounded,
                      obscureText: true,
                    ),
                    const SizedBox(height: 28),
                    const _TermsRow(),
                    const SizedBox(height: 38),
                    const _PrimaryButton(),
                    const SizedBox(height: 36),
                    const _DividerLabel(),
                    const SizedBox(height: 36),
                    const _GoogleButton(),
                    const SizedBox(height: 44),
                    const Center(child: _SignInPrompt()),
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

class _FieldBlock extends StatelessWidget {
  const _FieldBlock({
    required this.label,
    required this.hintText,
    required this.icon,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
  });

  final String label;
  final String hintText;
  final IconData icon;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AuthTextField(
      label: label,
      hintText: hintText,
      icon: icon,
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
  const _TermsRow();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 28,
          width: 28,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.fromBorderSide(
                BorderSide(
                  color: isDark
                      ? const Color(0xFF344556)
                      : const Color(0xFFC6D3E3),
                  width: 1.5,
                ),
              ),
              color: isDark ? const Color(0xFF162230) : Colors.white,
            ),
          ),
        ),
        SizedBox(width: 20),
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
                TextSpan(text: 'I agree to the '),
                TextSpan(
                  text: 'Terms of Service',
                  style: TextStyle(color: Color(0xFF557453)),
                ),
                TextSpan(text: ' and\n'),
                TextSpan(
                  text: 'Privacy Policy',
                  style: TextStyle(color: Color(0xFF557453)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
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
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Create Account',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            SizedBox(width: 14),
            Icon(Icons.arrow_forward, size: 28),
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
          padding: EdgeInsets.symmetric(horizontal: 18),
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
  const _GoogleButton();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return OutlinedButton(
      onPressed: () {},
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
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _GoogleMark(),
          SizedBox(width: 20),
          Text(
            'Sign up with Google',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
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
  const _SignInPrompt();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Text.rich(
      TextSpan(
        style: TextStyle(
          fontSize: 18,
          color: isDark ? const Color(0xFF9BAABB) : const Color(0xFF556880),
        ),
        children: [
          const TextSpan(text: 'Already have an account? '),
          TextSpan(
            text: 'Sign In',
            style: const TextStyle(
              color: Color(0xFF557453),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}

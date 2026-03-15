import 'package:flutter/material.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFFFBF7F1);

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
                  color: background,
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0A23374A),
                      blurRadius: 30,
                      offset: Offset(0, 12),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BrandHeader(),
                    SizedBox(height: 34),
                    Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 34,
                        height: 1.08,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF14213A),
                      ),
                    ),
                    SizedBox(height: 18),
                    Text(
                      'Join a community built on warmth and\nconnection.',
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.55,
                        color: Color(0xFF607085),
                      ),
                    ),
                    SizedBox(height: 46),
                    _FieldBlock(
                      label: 'Full Name',
                      hintText: 'Elizabeth Sterling',
                      icon: Icons.person,
                    ),
                    SizedBox(height: 28),
                    _FieldBlock(
                      label: 'Email Address',
                      hintText: 'elizabeth@example.com',
                      icon: Icons.email,
                    ),
                    SizedBox(height: 28),
                    _FieldBlock(
                      label: 'Password',
                      hintText: '••••••••',
                      icon: Icons.lock,
                      trailing: Icon(
                        Icons.visibility,
                        color: Color(0xFF96A7BE),
                        size: 26,
                      ),
                    ),
                    SizedBox(height: 28),
                    _TermsRow(),
                    SizedBox(height: 38),
                    _PrimaryButton(),
                    SizedBox(height: 36),
                    _DividerLabel(),
                    SizedBox(height: 36),
                    _GoogleButton(),
                    SizedBox(height: 44),
                    Center(
                      child: _SignInPrompt(),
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
    return Row(
      children: [
        Container(
          height: 52,
          width: 52,
          decoration: BoxDecoration(
            color: const Color(0xFF5A7D59),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.auto_awesome, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 14),
        const Text(
          'PresenceKeeper',
          style: TextStyle(
            color: Color(0xFF557453),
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
    this.trailing,
  });

  final String label;
  final String hintText;
  final IconData icon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1B2944),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          height: 92,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0xFFD8E1EC)),
          ),
          child: Row(
            children: [
              Icon(icon, color: const Color(0xFF99A9BF), size: 30),
              const SizedBox(width: 18),
              Expanded(
                child: Text(
                  hintText,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color(0xFF98A8BE),
                  ),
                ),
              ),
              trailing ?? const SizedBox.shrink(),
            ],
          ),
        ),
      ],
    );
  }
}

class _TermsRow extends StatelessWidget {
  const _TermsRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 28,
          width: 28,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.fromBorderSide(
                BorderSide(color: Color(0xFFC6D3E3), width: 1.5),
              ),
              color: Colors.white,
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
                color: Color(0xFF4F6278),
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
          shadowColor: const Color(0x225A7D59),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Create Account',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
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
    return const Row(
      children: [
        Expanded(child: Divider(color: Color(0xFFDCE4EF), thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Text(
            'Or continue with',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF91A1B8),
            ),
          ),
        ),
        Expanded(child: Divider(color: Color(0xFFDCE4EF), thickness: 1)),
      ],
    );
  }
}

class _GoogleButton extends StatelessWidget {
  const _GoogleButton();

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 92),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        side: const BorderSide(color: Color(0xFFD8E1EC)),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1E2B43),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _GoogleMark(),
          SizedBox(width: 20),
          Text(
            'Sign up with Google',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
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
    return const Text.rich(
      TextSpan(
        style: TextStyle(
          fontSize: 18,
          color: Color(0xFF556880),
        ),
        children: [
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
    );
  }
}

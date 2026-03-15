import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    const muted = Color(0xFF8B9CAF);
    const primary = Color(0xFF4B6B4F);
    const titleInk = Color(0xFF1E2B36);

    return Scaffold(
      backgroundColor: const Color(0xFFFBF7F1),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: onBack,
                    icon: const Icon(Icons.arrow_back, color: primary, size: 28),
                  ),
                  const Spacer(),
                  Container(
                    height: 46,
                    width: 46,
                    decoration: const BoxDecoration(
                      color: primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.shield, color: Colors.white, size: 22),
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
                    const Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: titleInk,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Sign in to your care dashboard',
                      style: TextStyle(fontSize: 16, color: Color(0xFF607085)),
                    ),
                    const SizedBox(height: 26),
                    const _OutlineField(
                      label: 'Email Address',
                      hintText: 'name@example.com',
                      icon: Icons.mail_outline,
                      labelColor: primary,
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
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
                      icon: Icons.lock_outline,
                      showEye: true,
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 54),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                          elevation: 6,
                          shadowColor: const Color(0x334B6B4F),
                        ),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: const [
                        Expanded(child: Divider(color: Color(0xFFE1E7EE))),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'OR',
                            style: TextStyle(color: muted, fontSize: 12, letterSpacing: 2),
                          ),
                        ),
                        Expanded(child: Divider(color: Color(0xFFE1E7EE))),
                      ],
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 54),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                        side: const BorderSide(color: Color(0xFFDFE6EE)),
                        backgroundColor: Colors.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          _GoogleMark(),
                          SizedBox(width: 10),
                          Text(
                            'Continue with Google',
                            style: TextStyle(fontSize: 16, color: Color(0xFF2A3A48)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    RichText(
                      text: const TextSpan(
                        text: 'New to PresenceKeeper? ',
                        style: TextStyle(color: Color(0xFF6A7B8E), fontSize: 14),
                        children: [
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
    this.labelColor = const Color(0xFF2A3A48),
    this.showEye = false,
  });

  final String label;
  final String hintText;
  final IconData icon;
  final Color labelColor;
  final bool showEye;

  @override
  Widget build(BuildContext context) {
    if (label.isNotEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: labelColor,
            ),
          ),
          const SizedBox(height: 10),
          _FieldInput(icon: icon, hintText: hintText, showEye: showEye),
        ],
      );
    }
    return _FieldInput(icon: icon, hintText: hintText, showEye: showEye);
  }
}

class _FieldInput extends StatelessWidget {
  const _FieldInput({
    required this.icon,
    required this.hintText,
    required this.showEye,
  });

  final IconData icon;
  final String hintText;
  final bool showEye;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: const Color(0xFFCED8E4)),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF8FA0B3)),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: const TextStyle(color: Color(0xFF9AA8B8)),
                  border: InputBorder.none,
                ),
                style: const TextStyle(color: Color(0xFF2A3A48), fontSize: 16),
              ),
            ),
            if (showEye) const Icon(Icons.visibility, color: Color(0xFF9FB0C1)),
          ],
        ),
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

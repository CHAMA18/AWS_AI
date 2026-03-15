import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.onGetStarted,
    required this.onLogin,
  });

  final VoidCallback onGetStarted;
  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const imageUrl =
        'https://lh3.googleusercontent.com/aida-public/AB6AXuB6X2vNsX17V4rl0GSZq8-ZUeMhofjvYqG6G9MVzcYSNH547x5KzC6GrvjZJx6ml_Nc5n0TUyF6P0VECMrycmdUNNOARofj2ELx685DNtoKK86zpb4kOcPB_B8WfxKokIZ2J1B_2a95nC3maHvUL7774oapcT5iwx_OeC4EkaCdwcxBLSZWKkrtxSo_nmaE73wjVMQZJqRAv5La-GxcYfN3eTdBiXUHZ70P7A9cU8OxMT5V3RD970BqZe029kMq1ntL7oLwvDFVgHY';

    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  isDark ? const Color(0x55111823) : const Color(0x33000000),
                  isDark ? const Color(0x88111823) : const Color(0x55000000),
                  isDark ? const Color(0xD9111823) : const Color(0x99000000),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: (isDark ? const Color(0xFF172230) : Colors.white)
                          .withValues(alpha: isDark ? 0.42 : 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: (isDark ? const Color(0xFF2C3A4B) : Colors.white)
                            .withValues(alpha: isDark ? 0.9 : 0.35),
                      ),
                    ),
                    child: const Icon(
                      Icons.accessibility_new,
                      size: 30,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'PresenceKeeper',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFF7F3EC),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    height: 4,
                    width: 54,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: isDark ? 0.72 : 0.6,
                      ),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Connecting generations\nthrough care.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 14),
                    child: Text(
                      'Your AI companion for aging-in-place\nand family connectivity.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: Color(0xFFD9E0E7),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: onGetStarted,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 54),
                      backgroundColor: isDark
                          ? const Color(0xFF1C2A39)
                          : Colors.white,
                      foregroundColor: const Color(0xFF4B6B4F),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                      elevation: 6,
                    ),
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: onLogin,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 54),
                      foregroundColor: Colors.white,
                      side: BorderSide(
                        color: (isDark ? const Color(0xFF3A4A5D) : Colors.white)
                            .withValues(alpha: isDark ? 1 : 0.35),
                      ),
                      backgroundColor:
                          (isDark ? const Color(0xFF1A2634) : Colors.white)
                              .withValues(alpha: isDark ? 0.56 : 0.12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    child: const Text(
                      'Log In',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 8,
                        width: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF39C37B),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'SECURED & ENCRYPTED',
                        style: TextStyle(
                          fontSize: 11,
                          letterSpacing: 2,
                          color: Color(0xFFD0D7DE),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

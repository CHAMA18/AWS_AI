import 'package:flutter/material.dart';
import 'auth_text_field.dart';

class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.hintText,
    required this.icon,
  });

  final String label;
  final String hintText;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AuthTextField(
      label: label,
      hintText: hintText,
      icon: icon,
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
        color: isDark ? const Color(0xFFF1F5FB) : const Color(0xFF2A3A48),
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

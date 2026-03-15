import 'package:flutter/material.dart';
import 'flows/welcome_flow.dart';
import 'theme/app_theme_controller.dart';

class PresenceKeeperApp extends StatelessWidget {
  const PresenceKeeperApp({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFFFBF7F1);
    const darkBackground = Color(0xFF111A23);
    const deepInk = Color(0xFF1E2B36);
    const lightInk = Color(0xFFF4F7FB);
    const sage = Color(0xFF4B6B4F);
    const muted = Color(0xFF6A7B8E);
    const darkMuted = Color(0xFF9EACBC);
    const border = Color(0xFFDFE6EE);
    const darkBorder = Color(0xFF2C3A4B);

    final lightTheme = ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: background,
      fontFamily: 'Satoshi',
      colorScheme: const ColorScheme.light(
        primary: sage,
        surface: Colors.white,
        onSurface: deepInk,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          color: deepInk,
        ),
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: deepInk,
        ),
        bodyLarge: TextStyle(fontSize: 16, height: 1.5, color: muted),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: sage, width: 1.2),
        ),
        hintStyle: const TextStyle(color: Color(0xFF9AA8B8)),
      ),
    );

    final darkTheme = ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      fontFamily: 'Satoshi',
      colorScheme: const ColorScheme.dark(
        primary: sage,
        surface: Color(0xFF162230),
        onSurface: lightInk,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          color: lightInk,
        ),
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: lightInk,
        ),
        bodyLarge: TextStyle(fontSize: 16, height: 1.5, color: darkMuted),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF162230),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: sage, width: 1.2),
        ),
        hintStyle: const TextStyle(color: Color(0xFF7F8B99)),
      ),
    );

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppThemeController.instance,
      builder: (context, themeMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'PresenceKeeper',
          themeMode: themeMode,
          theme: lightTheme,
          darkTheme: darkTheme,
          home: const WelcomeFlow(),
        );
      },
    );
  }
}

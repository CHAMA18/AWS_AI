import 'package:flutter/material.dart';
import 'flows/welcome_flow.dart';

class PresenceKeeperApp extends StatelessWidget {
  const PresenceKeeperApp({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFFFBF7F1);
    const deepInk = Color(0xFF1E2B36);
    const sage = Color(0xFF4B6B4F);
    const muted = Color(0xFF6A7B8E);
    const border = Color(0xFFDFE6EE);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PresenceKeeper',
      theme: ThemeData(
        scaffoldBackgroundColor: background,
        fontFamily: 'Georgia',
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
          bodyLarge: TextStyle(
            fontSize: 16,
            height: 1.5,
            color: muted,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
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
      ),
      home: const WelcomeFlow(),
    );
  }
}

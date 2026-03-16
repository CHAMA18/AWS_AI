import 'package:flutter/foundation.dart';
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

    final lightBaseTextTheme = ThemeData.light().textTheme.apply(
      fontFamily: 'Satoshi',
      bodyColor: deepInk,
      displayColor: deepInk,
    );
    final darkBaseTextTheme = ThemeData.dark().textTheme.apply(
      fontFamily: 'Satoshi',
      bodyColor: lightInk,
      displayColor: lightInk,
    );

    final lightTextTheme = lightBaseTextTheme.copyWith(
      headlineLarge: lightBaseTextTheme.headlineLarge?.copyWith(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        color: deepInk,
      ),
      headlineMedium: lightBaseTextTheme.headlineMedium?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: deepInk,
      ),
      bodyLarge: lightBaseTextTheme.bodyLarge?.copyWith(
        fontSize: 16,
        height: 1.5,
        color: muted,
      ),
    );
    final darkTextTheme = darkBaseTextTheme.copyWith(
      headlineLarge: darkBaseTextTheme.headlineLarge?.copyWith(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        color: lightInk,
      ),
      headlineMedium: darkBaseTextTheme.headlineMedium?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: lightInk,
      ),
      bodyLarge: darkBaseTextTheme.bodyLarge?.copyWith(
        fontSize: 16,
        height: 1.5,
        color: darkMuted,
      ),
    );

    final lightTheme = ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: background,
      fontFamily: 'Satoshi',
      colorScheme: const ColorScheme.light(
        primary: sage,
        surface: Colors.white,
        onSurface: deepInk,
      ),
      textTheme: lightTextTheme,
      primaryTextTheme: lightTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: deepInk,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: lightTextTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: deepInk,
        ),
        toolbarTextStyle: lightTextTheme.bodyMedium?.copyWith(color: deepInk),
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
      textTheme: darkTextTheme,
      primaryTextTheme: darkTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: darkBackground,
        foregroundColor: lightInk,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: darkTextTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: lightInk,
        ),
        toolbarTextStyle: darkTextTheme.bodyMedium?.copyWith(color: lightInk),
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
          builder: (context, child) {
            if (!kIsWeb || child == null) {
              return child ?? const SizedBox.shrink();
            }

            const deviceWidth = 430.0;
            const deviceHeight = 932.0;

            return ColoredBox(
              color: const Color(0xFFE7E0D5),
              child: Center(
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: SizedBox(
                    width: deviceWidth,
                    height: deviceHeight,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(36),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x22000000),
                            blurRadius: 32,
                            offset: Offset(0, 18),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(36),
                        child: MediaQuery(
                          data: MediaQuery.of(context).copyWith(
                            size: const Size(deviceWidth, deviceHeight),
                          ),
                          child: child,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
          home: const WelcomeFlow(),
        );
      },
    );
  }
}

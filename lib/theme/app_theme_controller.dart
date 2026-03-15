import 'package:flutter/material.dart';

class AppThemeController extends ValueNotifier<ThemeMode> {
  AppThemeController._() : super(ThemeMode.light);

  static final AppThemeController instance = AppThemeController._();

  bool get isDarkMode => value == ThemeMode.dark;

  void toggle() {
    value = isDarkMode ? ThemeMode.light : ThemeMode.dark;
  }

  void setMode(ThemeMode mode) {
    if (value == mode) {
      return;
    }
    value = mode;
  }
}

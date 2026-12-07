import 'package:flutter/material.dart';

class AppTheme {
  static const Map<String, Color> accentColors = {
    'Purple': Color(0xFF7C3AED),
    'Blue': Color(0xFF2563EB),
    'Teal': Color(0xFF0D9488),
    'Green': Color(0xFF16A34A),
    'Orange': Color(0xFFEA580C),
    'Rose': Color(0xFFE11D48),
    'Indigo': Color(0xFF4F46E5),
  };

  static ThemeData light(Color accent) {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.light,
      ),
    );
  }

  static ThemeData dark(Color accent) {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.dark,
      ),
    );
  }
}

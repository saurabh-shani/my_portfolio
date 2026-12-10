import 'package:flutter/material.dart';

class AppTheme {
  // --------------------------------------------------
  // ACCENT COLORS
  // --------------------------------------------------

  static const Map<String, Color> accentColors = {
    'Purple': Color(0xFF7C3AED),
    'Blue': Color(0xFF2563EB),
    'Teal': Color(0xFF0D9488),
    'Green': Color(0xFF16A34A),
    'Orange': Color(0xFFEA580C),
    'Rose': Color(0xFFE11D48),
    'Indigo': Color(0xFF4F46E5),
  };

  // --------------------------------------------------
  // LIGHT THEME COLORS
  // --------------------------------------------------

  static const Color lightBackground = Color(0xFFF6F7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceAlt = Color(0xFFEEF0F6);
  static const Color lightText = Color(0xFF171923);
  static const Color lightMutedText = Color(0xFF686D7A);
  static const Color lightBorder = Color(0xFFE3E5ED);

  // --------------------------------------------------
  // DARK THEME COLORS
  // --------------------------------------------------

  static const Color darkBackground = Color(0xFF090A10);
  static const Color darkSurface = Color(0xFF12141D);
  static const Color darkSurfaceAlt = Color(0xFF1B1E2A);
  static const Color darkText = Color(0xFFF4F4F8);
  static const Color darkMutedText = Color(0xFF9A9DAB);
  static const Color darkBorder = Color(0xFF292C39);

  // --------------------------------------------------
  // LIGHT THEME
  // --------------------------------------------------

  static ThemeData light(Color accent) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: accent,
          brightness: Brightness.light,
        ).copyWith(
          primary: accent,
          secondary: accent,
          surface: lightSurface,
          outline: lightBorder,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,

      scaffoldBackgroundColor: lightBackground,
      canvasColor: lightBackground,
      cardColor: lightSurface,
      dividerColor: lightBorder,

      textTheme: ThemeData.light().textTheme.apply(
        bodyColor: lightText,
        displayColor: lightText,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: lightBackground,
        foregroundColor: lightText,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),

      iconTheme: const IconThemeData(color: lightText),

      dividerTheme: const DividerThemeData(
        color: lightBorder,
        thickness: 1,
        space: 1,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: accent, width: 1.5),
        ),
      ),

      splashColor: accent.withValues(alpha: 0.08),
      highlightColor: accent.withValues(alpha: 0.04),
      hoverColor: accent.withValues(alpha: 0.05),
    );
  }

  // --------------------------------------------------
  // DARK THEME
  // --------------------------------------------------

  static ThemeData dark(Color accent) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: accent,
          brightness: Brightness.dark,
        ).copyWith(
          primary: accent,
          secondary: accent,
          surface: darkSurface,
          outline: darkBorder,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,

      scaffoldBackgroundColor: darkBackground,
      canvasColor: darkBackground,
      cardColor: darkSurface,
      dividerColor: darkBorder,

      textTheme: ThemeData.dark().textTheme.apply(
        bodyColor: darkText,
        displayColor: darkText,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackground,
        foregroundColor: darkText,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),

      iconTheme: const IconThemeData(color: darkText),

      dividerTheme: const DividerThemeData(
        color: darkBorder,
        thickness: 1,
        space: 1,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: accent, width: 1.5),
        ),
      ),

      splashColor: accent.withValues(alpha: 0.12),
      highlightColor: accent.withValues(alpha: 0.06),
      hoverColor: accent.withValues(alpha: 0.08),
    );
  }
}

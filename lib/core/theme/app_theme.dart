import 'package:flutter/material.dart';

class AppTheme {
  // Shadcn Zinc Palette
  static const Color background = Color(0xFF09090b);
  static const Color foreground = Color(0xFFfafafa);
  static const Color card = Color(0xFF09090b); // In Shadcn, cards often have the same bg but distinct borders
  static const Color cardForeground = Color(0xFFfafafa);
  static const Color popover = Color(0xFF09090b);
  static const Color popoverForeground = Color(0xFFfafafa);
  static const Color primary = Color(0xFFfafafa);
  static const Color primaryForeground = Color(0xFF18181b);
  static const Color secondary = Color(0xFF27272a);
  static const Color secondaryForeground = Color(0xFFfafafa);
  static const Color muted = Color(0xFF27272a);
  static const Color mutedForeground = Color(0xFFa1a1aa);
  static const Color accent = Color(0xFF27272a);
  static const Color accentForeground = Color(0xFFfafafa);
  static const Color destructive = Color(0xFFef4444);
  static const Color destructiveForeground = Color(0xFFfafafa);
  static const Color border = Color(0xFF27272a);
  static const Color input = Color(0xFF27272a);
  static const Color ring = Color(0xFFd4d4d8);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        onPrimary: primaryForeground,
        secondary: secondary,
        onSecondary: secondaryForeground,
        surface: card,
        onSurface: cardForeground,
        error: destructive,
        onError: destructiveForeground,
        outline: border,
      ),
      fontFamily: 'Inter',
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: foreground, fontWeight: FontWeight.bold),
        displayMedium: TextStyle(color: foreground, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: foreground, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: foreground),
        bodyMedium: TextStyle(color: mutedForeground),
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: border, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: foreground,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: foreground),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: primaryForeground,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
        labelStyle: const TextStyle(color: mutedForeground),
        hintStyle: const TextStyle(color: mutedForeground),
      ),
    );
  }
}

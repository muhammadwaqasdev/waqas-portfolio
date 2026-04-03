import 'package:flutter/material.dart';

class AppTheme {
  static const _canvas = Color(0xFFF6F1EA);
  static const _surface = Color(0xFFFFFCF8);
  static const _surfaceMuted = Color(0xFFECE2D5);
  static const _ink = Color(0xFF1E1B18);
  static const _mutedInk = Color(0xFF6C6258);
  static const _accent = Color(0xFF7B5E45);

  static ThemeData get theme {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme:
          ColorScheme.fromSeed(
            seedColor: _accent,
            brightness: Brightness.light,
            surface: _surface,
          ).copyWith(
            primary: _accent,
            onPrimary: Colors.white,
            secondary: _surfaceMuted,
            onSecondary: _ink,
            surface: _surface,
            onSurface: _ink,
          ),
      scaffoldBackgroundColor: _canvas,
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displayLarge: const TextStyle(
          fontSize: 72,
          height: 0.95,
          fontWeight: FontWeight.w700,
          letterSpacing: -3,
          color: _ink,
        ),
        displayMedium: const TextStyle(
          fontSize: 52,
          height: 1,
          fontWeight: FontWeight.w700,
          letterSpacing: -2.2,
          color: _ink,
        ),
        headlineMedium: const TextStyle(
          fontSize: 32,
          height: 1.1,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.2,
          color: _ink,
        ),
        titleLarge: const TextStyle(
          fontSize: 22,
          height: 1.2,
          fontWeight: FontWeight.w600,
          color: _ink,
        ),
        titleMedium: const TextStyle(
          fontSize: 16,
          height: 1.3,
          fontWeight: FontWeight.w600,
          color: _ink,
        ),
        bodyLarge: const TextStyle(fontSize: 16, height: 1.7, color: _ink),
        bodyMedium: const TextStyle(
          fontSize: 14,
          height: 1.7,
          color: _mutedInk,
        ),
        labelLarge: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
          color: _ink,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: _ink,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: _surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        margin: EdgeInsets.zero,
      ),
      dividerColor: _surfaceMuted,
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: _surfaceMuted,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        labelStyle: const TextStyle(color: _ink, fontWeight: FontWeight.w600),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class AppTheme {
  static const _canvas = Color(0xFFF8F2EA);
  static const _surface = Color(0xFFFFFCF7);
  static const _surfaceMuted = Color(0xFFE9DFD1);
  static const _ink = Color(0xFF171513);
  static const _mutedInk = Color(0xFF5E5851);
  static const _accent = Color(0xFFB85C38);
  static const _accentSoft = Color(0xFFF1C8A8);
  static const _deep = Color(0xFF1E2A28);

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
            tertiary: _accentSoft,
            surface: _surface,
            onSurface: _ink,
          ),
      scaffoldBackgroundColor: _canvas,
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displayLarge: const TextStyle(
          fontSize: 76,
          height: 0.95,
          fontWeight: FontWeight.w700,
          letterSpacing: -3.4,
          color: _ink,
        ),
        displayMedium: const TextStyle(
          fontSize: 54,
          height: 1,
          fontWeight: FontWeight.w700,
          letterSpacing: -2.4,
          color: _ink,
        ),
        headlineMedium: const TextStyle(
          fontSize: 32,
          height: 1.08,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.3,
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
          height: 1.35,
          fontWeight: FontWeight.w600,
          color: _ink,
        ),
        bodyLarge: const TextStyle(fontSize: 16, height: 1.75, color: _ink),
        bodyMedium: const TextStyle(
          fontSize: 14,
          height: 1.7,
          color: _mutedInk,
        ),
        labelLarge: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.35,
          color: _ink,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: _ink,
        centerTitle: false,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _ink,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _ink,
          side: const BorderSide(color: _surfaceMuted),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: _surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: const BorderSide(color: Color(0x1A171513)),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerColor: _surfaceMuted,
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: const Color(0xFFF2E7DB),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        labelStyle: const TextStyle(color: _ink, fontWeight: FontWeight.w600),
      ),
      extensions: const <ThemeExtension<dynamic>>[
        PortfolioPalette(deep: _deep, accentSoft: _accentSoft),
      ],
    );
  }
}

class PortfolioPalette extends ThemeExtension<PortfolioPalette> {
  const PortfolioPalette({required this.deep, required this.accentSoft});

  final Color deep;
  final Color accentSoft;

  @override
  ThemeExtension<PortfolioPalette> copyWith({Color? deep, Color? accentSoft}) {
    return PortfolioPalette(
      deep: deep ?? this.deep,
      accentSoft: accentSoft ?? this.accentSoft,
    );
  }

  @override
  ThemeExtension<PortfolioPalette> lerp(
    covariant ThemeExtension<PortfolioPalette>? other,
    double t,
  ) {
    if (other is! PortfolioPalette) {
      return this;
    }

    return PortfolioPalette(
      deep: Color.lerp(deep, other.deep, t) ?? deep,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t) ?? accentSoft,
    );
  }
}

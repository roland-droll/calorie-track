import 'package:flutter/material.dart';

/// 5 Theme-Farbpaletten für CalorieTrack
/// Jede Palette hat: Primary, PrimaryDark, Secondary, Background, Surface, SurfaceLight, TextPrimary, TextSecondary

class AppColors {
  // Gemeinsame Farben (alle Themes)
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
  
  // BMI-Kategorien-Farben
  static const Color bmiUnderweight = Color(0xFF3B82F6); // Blau
  static const Color bmiNormal = Color(0xFF22C55E);      // Grün
  static const Color bmiOverweight = Color(0xFFF59E0B);  // Orange
  static const Color bmiObese = Color(0xFFEF4444);       // Rot
}

/// Theme 1: Emerald (Standard)
class EmeraldTheme {
  static const Color primary = Color(0xFF10B981);
  static const Color primaryDark = Color(0xFF059669);
  static const Color secondary = Color(0xFF34D399);
  static const Color background = Color(0xFF0F172A);
  static const Color surface = Color(0xFF1E293B);
  static const Color surfaceLight = Color(0xFF334155);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  
  static ColorScheme get colorScheme => const ColorScheme.dark(
    primary: primary,
    primaryContainer: primaryDark,
    secondary: secondary,
    surface: surface,
    surfaceContainerHighest: surfaceLight,
    background: background,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: textPrimary,
    onBackground: textPrimary,
    error: AppColors.error,
  );
}

/// Theme 2: Ocean
class OceanTheme {
  static const Color primary = Color(0xFF0EA5E9);
  static const Color primaryDark = Color(0xFF0284C7);
  static const Color secondary = Color(0xFF38BDF8);
  static const Color background = Color(0xFF0F172A);
  static const Color surface = Color(0xFF1E293B);
  static const Color surfaceLight = Color(0xFF334155);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  
  static ColorScheme get colorScheme => const ColorScheme.dark(
    primary: primary,
    primaryContainer: primaryDark,
    secondary: secondary,
    surface: surface,
    surfaceContainerHighest: surfaceLight,
    background: background,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: textPrimary,
    onBackground: textPrimary,
    error: AppColors.error,
  );
}

/// Theme 3: Sunset
class SunsetTheme {
  static const Color primary = Color(0xFFF97316);
  static const Color primaryDark = Color(0xFFEA580C);
  static const Color secondary = Color(0xFFFB923C);
  static const Color background = Color(0xFF0F172A);
  static const Color surface = Color(0xFF1E293B);
  static const Color surfaceLight = Color(0xFF334155);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  
  static ColorScheme get colorScheme => const ColorScheme.dark(
    primary: primary,
    primaryContainer: primaryDark,
    secondary: secondary,
    surface: surface,
    surfaceContainerHighest: surfaceLight,
    background: background,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: textPrimary,
    onBackground: textPrimary,
    error: AppColors.error,
  );
}

/// Theme 4: Berry
class BerryTheme {
  static const Color primary = Color(0xFFD946EF);
  static const Color primaryDark = Color(0xFFC026D3);
  static const Color secondary = Color(0xFFE879F9);
  static const Color background = Color(0xFF0F172A);
  static const Color surface = Color(0xFF1E293B);
  static const Color surfaceLight = Color(0xFF334155);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  
  static ColorScheme get colorScheme => const ColorScheme.dark(
    primary: primary,
    primaryContainer: primaryDark,
    secondary: secondary,
    surface: surface,
    surfaceContainerHighest: surfaceLight,
    background: background,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: textPrimary,
    onBackground: textPrimary,
    error: AppColors.error,
  );
}

/// Theme 5: Mono
class MonoTheme {
  static const Color primary = Color(0xFF64748B);
  static const Color primaryDark = Color(0xFF475569);
  static const Color secondary = Color(0xFF94A3B8);
  static const Color background = Color(0xFF020617);
  static const Color surface = Color(0xFF0F172A);
  static const Color surfaceLight = Color(0xFF1E293B);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  
  static ColorScheme get colorScheme => const ColorScheme.dark(
    primary: primary,
    primaryContainer: primaryDark,
    secondary: secondary,
    surface: surface,
    surfaceContainerHighest: surfaceLight,
    background: background,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: textPrimary,
    onBackground: textPrimary,
    error: AppColors.error,
  );
}

/// Theme-Enum für einfachen Zugriff
enum AppTheme {
  emerald,
  ocean,
  sunset,
  berry,
  mono;
  
  String get displayName {
    switch (this) {
      case AppTheme.emerald:
        return 'Emerald';
      case AppTheme.ocean:
        return 'Ocean';
      case AppTheme.sunset:
        return 'Sunset';
      case AppTheme.berry:
        return 'Berry';
      case AppTheme.mono:
        return 'Mono';
    }
  }
  
  String get description {
    switch (this) {
      case AppTheme.emerald:
        return 'Frisch & motivierend';
      case AppTheme.ocean:
        return 'Klar & fokussiert';
      case AppTheme.sunset:
        return 'Warm & energiegeladen';
      case AppTheme.berry:
        return 'Modern & stylisch';
      case AppTheme.mono:
        return 'Pur & minimalistisch';
    }
  }
  
  ColorScheme get colorScheme {
    switch (this) {
      case AppTheme.emerald:
        return EmeraldTheme.colorScheme;
      case AppTheme.ocean:
        return OceanTheme.colorScheme;
      case AppTheme.sunset:
        return SunsetTheme.colorScheme;
      case AppTheme.berry:
        return BerryTheme.colorScheme;
      case AppTheme.mono:
        return MonoTheme.colorScheme;
    }
  }
  
  Color get primaryColor {
    switch (this) {
      case AppTheme.emerald:
        return EmeraldTheme.primary;
      case AppTheme.ocean:
        return OceanTheme.primary;
      case AppTheme.sunset:
        return SunsetTheme.primary;
      case AppTheme.berry:
        return BerryTheme.primary;
      case AppTheme.mono:
        return MonoTheme.primary;
    }
  }
}

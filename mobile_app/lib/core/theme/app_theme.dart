import 'package:flutter/material.dart';

/// Brand and semantic color tokens matching the Zevro visual design.
abstract final class ZevroColors {
  // Primary purple accents
  static const Color primary = Color(0xFF6C3BF5);
  static const Color primaryLight = Color(0xFF8B5CF6);
  static const Color primaryDark = Color(0xFF5225D1);
  static const Color primarySoft = Color(0xFFEDE9FE);

  // Dark cosmic surfaces (Splash, Admin Login, Admin Drawer)
  static const Color darkBg = Color(0xFF0F0D1E);
  static const Color darkSurface = Color(0xFF191632);
  static const Color darkCard = Color(0xFF231F42);
  static const Color darkBorder = Color(0xFF332D59);

  // Light app surfaces (User Panel & Admin content)
  static const Color lightBg = Color(0xFFF6F5FB);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color surfaceTint = Color(0xFFF0EDF9);
  static const Color borderLight = Color(0xFFE5E1F2);

  // Typography
  static const Color textPrimary = Color(0xFF17152B);
  static const Color textSecondary = Color(0xFF6A6680);
  static const Color textOnDark = Color(0xFFF8F7FF);
  static const Color textMutedDark = Color(0xFFA9A4C7);

  // Status
  static const Color success = Color(0xFF10B981);
  static const Color successSoft = Color(0xFFD1FAE5);
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerSoft = Color(0xFFFEE2E2);
  static const Color warning = Color(0xFFF59E0B);
}

/// Centralized Material 3 themes and gradients for Zevro.
abstract final class AppTheme {
  static const LinearGradient cosmicBackground = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1E1445),
      ZevroColors.darkBg,
      Color(0xFF170F33),
    ],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      ZevroColors.primaryLight,
      ZevroColors.primary,
      ZevroColors.primaryDark,
    ],
  );

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: ZevroColors.primary,
      brightness: Brightness.light,
      primary: ZevroColors.primary,
      onPrimary: Colors.white,
      surface: ZevroColors.lightBg,
      onSurface: ZevroColors.textPrimary,
      error: ZevroColors.danger,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: ZevroColors.lightBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: ZevroColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        iconTheme: IconThemeData(color: ZevroColors.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: ZevroColors.cardLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: ZevroColors.borderLight),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ZevroColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ZevroColors.textPrimary,
          minimumSize: const Size(double.infinity, 50),
          side: const BorderSide(color: ZevroColors.borderLight),
          backgroundColor: ZevroColors.cardLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ZevroColors.cardLight,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        hintStyle: const TextStyle(
          color: ZevroColors.textSecondary,
          fontSize: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ZevroColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ZevroColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ZevroColors.primary, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ZevroColors.danger),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: ZevroColors.surfaceTint,
        selectedColor: ZevroColors.primary,
        labelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: ZevroColors.textPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        side: BorderSide.none,
      ),
    );
  }
}

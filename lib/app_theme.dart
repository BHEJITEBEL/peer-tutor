import 'package:flutter/material.dart';

class AppColors {
  static const violet = Color(0xFF6949DF);
  static const violet2 = Color(0xFF8667F7);
  static const lavender = Color(0xFFB2A8D8);
  static const softViolet = Color(0xFFF1EEFD);
  static const background = Color(0xFFF6F7FC);
  static const ink = Color(0xFF1C1B2E);
  static const muted = Color(0xFF6E6C84);
  static const border = Color(0xFFEAEAF4);
  static const blue = Color(0xFF3273DC);
  static const coral = Color(0xFFC84550);
  static const pink = Color(0xFFD53FB4);
  static const amber = Color(0xFFD97706);
  static const teal = Color(0xFF0D9488);
  static const gold = Color(0xFFFBBF24);
  static const green = Color(0xFF15803D);

  static Color subject(String subject) {
    switch (subject) {
      case 'Computer Science':
        return violet;
      case 'Mathematics':
        return coral;
      case 'Physics':
        return blue;
      case 'Information Technology':
        return pink;
      case 'Economics':
        return amber;
      case 'Sciences':
        return teal;
      default:
        return const Color(0xFF4F46E5);
    }
  }

  static Color subjectTint(String subject) {
    switch (subject) {
      case 'Computer Science':
        return softViolet;
      case 'Mathematics':
        return const Color(0xFFFDF0F1);
      case 'Physics':
        return const Color(0xFFEEF4FF);
      case 'Information Technology':
        return const Color(0xFFFDF0FA);
      case 'Economics':
        return const Color(0xFFFEF6E7);
      case 'Sciences':
        return const Color(0xFFECFDF9);
      default:
        return const Color(0xFFEEF2FF);
    }
  }
}

class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.violet,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.violet,
      secondary: AppColors.blue,
      surface: Colors.white,
      error: AppColors.coral,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      visualDensity: VisualDensity.standard,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.ink,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: AppColors.ink,
          fontSize: 21,
          fontWeight: FontWeight.w700,
        ),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: AppColors.ink,
          fontSize: 23,
          fontWeight: FontWeight.w700,
          height: 1.2,
        ),
        titleLarge: TextStyle(
          color: AppColors.ink,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: TextStyle(
          color: AppColors.ink,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(color: AppColors.ink, fontSize: 15),
        bodyMedium: TextStyle(color: AppColors.ink, fontSize: 14),
        bodySmall: TextStyle(color: AppColors.muted, fontSize: 12),
        labelLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
      cardTheme: const CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          side: BorderSide(color: AppColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        hintStyle: const TextStyle(color: AppColors.muted, fontSize: 14),
        labelStyle: const TextStyle(color: AppColors.muted, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.violet, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.violet,
          foregroundColor: Colors.white,
          minimumSize: const Size(44, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.violet,
          minimumSize: const Size(44, 46),
          side: const BorderSide(color: AppColors.border),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        selectedColor: AppColors.softViolet,
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        labelStyle: const TextStyle(fontSize: 13, color: AppColors.ink),
        secondaryLabelStyle: const TextStyle(
          fontSize: 13,
          color: AppColors.violet,
          fontWeight: FontWeight.w600,
        ),
      ),
      dividerColor: AppColors.border,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Colors.black;
  static const Color accent = Color(0xFF6C47FF);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white54;
  static const Color divider = Color(0xFF222222);
  static const Color cardDark = Color(0xFF2A2A2A);
}

class AppTheme {
  static ThemeData darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        surface: AppColors.background,
      ),
    );
  }
}
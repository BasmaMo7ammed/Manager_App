import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFF7F1E8);
  static const Color primary = Color(0xFFD96C4A);
  static const Color charcoal = Color(0xFF2D3436);
  static const Color sand = Color(0xFFE8D8C7);
  static const Color white = Colors.white;
  static const Color textLight = Color(0xFF8B8178);
  static const Color danger = Color(0xFFE45D5D);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
      ),
      fontFamily: 'Roboto',
    );
  }
}

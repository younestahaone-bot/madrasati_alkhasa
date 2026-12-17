import 'package:flutter/material.dart';

class AppTheme {
  static const Color backgroundCream = Color(0xFFFFFBF2);
  static const Color textDark = Color(0xFF1F2937);
  static const Color starGold = Color(0xFFFFB703);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundCream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF4EA8DE),
        surface: backgroundCream,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: textDark,
        ),
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: textDark,
        ),
        bodyLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: textDark,
        ),
      ),
    );
  }
}

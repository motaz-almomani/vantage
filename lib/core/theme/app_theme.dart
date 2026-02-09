import 'package:flutter/material.dart';

class AppTheme {
  static const Color darkBrown = Color(0xFF7B542F);
  static const Color gold = Color(0xFFB6771D);
  static const Color brightOrange = Color(0xFFFF9D00);
  static const Color lightGold = Color(0xFFFFCF71);
  static const Color background = Color(0xFFFDF8F2);

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: gold,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: gold,
        primary: gold,
        secondary: brightOrange,
        surface: Colors.white,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBrown,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(color: darkBrown, fontWeight: FontWeight.bold, fontSize: 24),
        titleLarge: TextStyle(color: darkBrown, fontWeight: FontWeight.bold, fontSize: 18),
        bodyMedium: TextStyle(color: Colors.black87, fontSize: 14),
      ),
      useMaterial3: true,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: gold,
      scaffoldBackgroundColor: const Color(0xFF1A1A1A),
      colorScheme: ColorScheme.fromSeed(
        seedColor: gold,
        primary: gold,
        secondary: brightOrange,
        surface: const Color(0xFF2C2C2C),
        brightness: Brightness.dark,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      useMaterial3: true,
    );
  }
}

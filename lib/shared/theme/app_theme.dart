import 'package:flutter/material.dart';

class AppTheme {
  static const Color backgroundColor = Color(0xFFF6F7FB);
  static const Color primaryColor = Color(0xFF3B82F6);
  static const Color accentColor = Color(0xFF6366F1);

  static const TextStyle headingStyle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );

  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: backgroundColor,
    primaryColor: primaryColor,
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
      fillColor: Colors.white,
    ),
    textTheme: const TextTheme(titleLarge: headingStyle),
  );
}

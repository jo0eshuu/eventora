import 'package:flutter/material.dart';

class AppTheme {
  static const Color burgundy = Color(0xFF800020);
  static const Color darkBurgundy = Color(0xFF4A0E1C);
  static const Color gold = Color(0xFFD4AF77);
  static const Color cream = Color(0xFFFFF8F0);
  static const Color blush = Color(0xFFF3E4E7);
  static const Color charcoal = Color(0xFF2D2424);
  static const Color grey = Color(0xFF786565);
  static const Color success = Color(0xFF16A34A);
  static const Color danger = Color(0xFFDC2626);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: cream,

    colorScheme: ColorScheme.fromSeed(
      seedColor: burgundy,
      primary: burgundy,
      onPrimary: Colors.white,
      secondary: gold,
      onSecondary: darkBurgundy,
      surface: cream,
      onSurface: charcoal,
      error: danger,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: cream,
      foregroundColor: darkBurgundy,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: darkBurgundy,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: burgundy,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 55),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: burgundy,
        minimumSize: const Size(double.infinity, 55),
        side: const BorderSide(color: burgundy),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      prefixIconColor: burgundy,
      suffixIconColor: grey,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: gold),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: burgundy, width: 2),
      ),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: burgundy,
      foregroundColor: Colors.white,
    ),

    snackBarTheme: const SnackBarThemeData(
      backgroundColor: darkBurgundy,
      contentTextStyle: TextStyle(color: Colors.white),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

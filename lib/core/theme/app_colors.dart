import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // ================= Colors =================

  static const Color primary = Color(0xff05172F);
  static const Color secondary = Color(0xffBAD4EE);
  static const Color background = Color(0xffF5F6FA);

  static const Color success = Color(0xff189144);
  static const Color danger = Color(0xff620000);
  static const Color warning = Color(0xff675C07);

  static const Color cardColor = Colors.white;

  // ================= Theme =================

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor: background,

    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
      primary: primary,
      secondary: secondary,
    ),

    // ================= AppBar =================

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: primary,
      elevation: 0,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: primary,
      ),
    ),

    // ================= Cards =================

    cardTheme: CardThemeData(
      color: cardColor,
      elevation: 3,
      shadowColor: Colors.black12,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),

    // ================= Icons =================

    iconTheme: const IconThemeData(
      color: primary,
      size: 24,
    ),

    // ================= Divider =================

    dividerTheme: const DividerThemeData(
      thickness: 1,
      color: Color(0xffE7EAF0),
    ),

    // ================= Text =================

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: primary,
      ),

      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: primary,
      ),

      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: primary,
      ),

      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: primary,
      ),

      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primary,
      ),

      bodyLarge: TextStyle(
        fontSize: 16,
        color: Colors.black87,
      ),

      bodyMedium: TextStyle(
        fontSize: 14,
        color: Colors.black54,
      ),

      bodySmall: TextStyle(
        fontSize: 12,
        color: Colors.black45,
      ),
    ),

    // ================= Input =================

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xffE3E7EE),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: primary,
          width: 2,
        ),
      ),
    ),

    // ================= Buttons =================

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 52),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary,
        side: const BorderSide(color: primary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),

    chipTheme: ChipThemeData(
      backgroundColor: secondary.withOpacity(.25),
      selectedColor: primary,
      disabledColor: Colors.grey.shade200,
      labelStyle: const TextStyle(
        color: primary,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
    ),
  );
}
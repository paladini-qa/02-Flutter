import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData getTheme(Color seedColor, bool isDarkMode) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: isDarkMode ? Brightness.dark : Brightness.light,
        primary: seedColor,
        secondary: _getSecondaryColor(seedColor),
        tertiary: _getTertiaryColor(seedColor),
        surface: isDarkMode ? Colors.grey[900]! : Colors.white,
        background: isDarkMode ? Colors.grey[850]! : Colors.grey[50]!,
        error: Colors.red,
        onError: Colors.white,
      ),
      fontFamily: 'Roboto',
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
            fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: -0.5),
        headlineMedium: TextStyle(
            fontSize: 22, fontWeight: FontWeight.w600, letterSpacing: -0.25),
        headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(fontSize: 16, height: 1.5),
        bodyMedium: TextStyle(fontSize: 14, height: 1.4),
        bodySmall: TextStyle(fontSize: 12, height: 1.3),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: seedColor,
        foregroundColor: Colors.white,
        elevation: 4,
        centerTitle: true,
        titleTextStyle: const TextStyle(
            fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: seedColor,
          foregroundColor: Colors.white,
          elevation: 4,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(28.0)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: seedColor, width: 2),
        ),
        filled: true,
        fillColor: isDarkMode ? Colors.grey[800] : Colors.grey[50],
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      iconTheme: IconThemeData(color: seedColor, size: 24),
      dividerTheme: DividerThemeData(
        color: isDarkMode ? Colors.grey[700] : Colors.grey[300],
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: Colors.green,
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        behavior: SnackBarBehavior.floating,
      ),
      useMaterial3: true,
    );
  }

  static Color _getSecondaryColor(Color primary) {
    switch (primary) {
      case Colors.blue:
        return Colors.indigo;
      case Colors.purple:
        return Colors.deepPurple;
      case Colors.green:
        return Colors.lightGreen;
      case Colors.orange:
        return Colors.red;
      case Colors.pink:
        return Colors.purple;
      case Colors.teal:
        return Colors.cyan;
      case Colors.indigo:
        return Colors.blue;
      case Colors.red:
        return Colors.pink;
      default:
        return Colors.indigo;
    }
  }

  static Color _getTertiaryColor(Color primary) {
    switch (primary) {
      case Colors.blue:
        return Colors.teal;
      case Colors.purple:
        return Colors.pink;
      case Colors.green:
        return Colors.teal;
      case Colors.orange:
        return Colors.amber;
      case Colors.pink:
        return Colors.purple;
      case Colors.teal:
        return Colors.green;
      case Colors.indigo:
        return Colors.purple;
      case Colors.red:
        return Colors.orange;
      default:
        return Colors.teal;
    }
  }
}

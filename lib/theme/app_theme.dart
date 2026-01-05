import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Pastel Color Palette
  static const Color lightGreen = Color(0xFFC1E1C1); // Pastel Green
  static const Color softYellow = Color(0xFFFFF5BA); // Pastel Yellow
  static const Color palePurple = Color(0xFFE6E6FA); // Pastel Purple
  static const Color softBlue = Color(0xFFAEC6CF); // Pastel Blue
  static const Color cream = Color(0xFFFAF9F6); // Clean Off-White

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: softBlue,
        brightness: Brightness.light,
        primary: softBlue,
        secondary: palePurple,
        tertiary: lightGreen,
        background: cream,
        surface: Colors.white,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(),
      scaffoldBackgroundColor: cream,
      appBarTheme: const AppBarTheme(
        backgroundColor: cream,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: softBlue,
        brightness: Brightness.dark,
        primary: softBlue,
        secondary: palePurple,
        tertiary: lightGreen,
        background: const Color(0xFF121212),
        surface: const Color(0xFF1E1E1E),
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      scaffoldBackgroundColor: const Color(0xFF121212),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF121212),
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF1E1E1E),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}

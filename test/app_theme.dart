import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final Color _lightPrimaryColor = Colors.blue.shade800;
  static final Color _lightOnPrimaryColor = Colors.white;
  static final Color _lightSecondaryColor = Colors.amber.shade700;

  static final Color _darkPrimaryColor = Colors.blue.shade300;
  static final Color _darkOnPrimaryColor = Colors.black;
  static final Color _darkSecondaryColor = Colors.amber.shade300;

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: Colors.grey.shade100,
    colorScheme: ColorScheme.light(
      primary: _lightPrimaryColor,
      onPrimary: _lightOnPrimaryColor,
      secondary: _lightSecondaryColor,
      surface: Colors.white,
      onSurface: Colors.black,
      error: Colors.red,
      onError: Colors.white,
    ),
    textTheme: _textTheme(ThemeData.light().textTheme),
    appBarTheme: AppBarTheme(
      backgroundColor: _lightPrimaryColor,
      foregroundColor: _lightOnPrimaryColor,
      elevation: 4,
      titleTextStyle: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: Colors.grey.shade900,
    colorScheme: ColorScheme.dark(
      primary: _darkPrimaryColor,
      onPrimary: _darkOnPrimaryColor,
      secondary: _darkSecondaryColor,
      surface: Colors.grey.shade800,
      onSurface: Colors.white,
      error: Colors.red.shade400,
      onError: Colors.black,
    ),
    textTheme: _textTheme(ThemeData.dark().textTheme),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.grey.shade800,
      foregroundColor: Colors.white,
      elevation: 4,
      titleTextStyle: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
    ),
  );

  static TextTheme _textTheme(TextTheme base) {
    return GoogleFonts.poppinsTextTheme(base).copyWith(
      headlineSmall: GoogleFonts.poppins(fontWeight: FontWeight.bold),
      titleLarge: GoogleFonts.poppins(fontWeight: FontWeight.bold),
    );
  }
}
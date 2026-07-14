import 'package:flutter/material.dart';

class AppTheme {
  static const Color _primary = Color(0xFF5B6CFF);
  static const Color _secondary = Color(0xFF7C4DFF);
  static const Color _surface = Color(0xFFF7F8FF);
  static const Color _text = Color(0xFF1F2A44);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: _surface,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _primary,
          brightness: Brightness.light,
          primary: _primary,
          secondary: _secondary,
        ),
        textTheme: Typography.blackMountainView.copyWith(
          headlineMedium: const TextStyle(
            color: _text,
            fontWeight: FontWeight.w700,
          ),
          titleLarge: const TextStyle(
            color: _text,
            fontWeight: FontWeight.w600,
          ),
          bodyMedium: const TextStyle(color: Color(0xFF5E6780)),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: _text,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          color: Colors.white,
          shadowColor: const Color(0xFF5B6CFF).withValues(alpha: 0.12),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: _primary, width: 1.5),
          ),
        ),
      );

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: _primary,
          brightness: Brightness.dark,
          primary: _primary,
          secondary: _secondary,
        ),
        textTheme: Typography.whiteMountainView.copyWith(
          headlineMedium: const TextStyle(
            fontWeight: FontWeight.w700,
          ),
          titleLarge: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
          bodyMedium: const TextStyle(color: Color(0xFFCBD5E1)),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          color: const Color(0xFF172033),
          shadowColor: Colors.black.withValues(alpha: 0.25),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF172033),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: _primary, width: 1.5),
          ),
        ),
      );
}

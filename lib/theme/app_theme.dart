import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Color Palette
  static const Color bgColor = Color(0xFF0A0F1E);
  static const Color surfaceColor = Color(0xFF111827);
  static const Color cardColor = Color(0xFF1A2235);
  static const Color primary = Color(0xFF6366F1);
  static const Color secondary = Color(0xFF22D3EE);
  static const Color success = Color(0xFF4ADE80);
  static const Color warning = Color(0xFFFBBF24);
  static const Color danger = Color(0xFFF87171);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF9CA3AF);

  // Theme Data
  static ThemeData get theme => ThemeData(
        scaffoldBackgroundColor: bgColor,
        fontFamily: GoogleFonts.inter().fontFamily,
        colorScheme: ColorScheme.dark(
          background: bgColor,
          surface: surfaceColor,
          primary: primary,
          secondary: secondary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: textPrimary),
          titleTextStyle: TextStyle(
            color: textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: surfaceColor,
          selectedItemColor: primary,
          unselectedItemColor: textMuted,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
        ),
      );

  // Glassmorphism Card Decoration
  static BoxDecoration get glassCard => BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: primary.withOpacity(0.08),
            blurRadius: 24,
            spreadRadius: 0,
          ),
        ],
      );

  // Gradient Border Card
  static BoxDecoration gradientBorderCard({
    List<Color>? gradientColors,
    Color? backgroundColor,
  }) =>
      BoxDecoration(
        color: backgroundColor ?? Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          width: 1.5,
          color: Colors.transparent,
        ),
        boxShadow: [
          BoxShadow(
            color: (gradientColors?.first ?? primary).withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 0,
          ),
        ],
      );

  // Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF22D3EE),
  ];

  static const List<Color> successGradient = [
    Color(0xFF4ADE80),
    Color(0xFF22D3EE),
  ];

  static const List<Color> dangerGradient = [
    Color(0xFFF87171),
    Color(0xFFFBBF24),
  ];
}
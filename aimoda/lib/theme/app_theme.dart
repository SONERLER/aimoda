import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Ana renkler — canlı, feminen palet
  static const background = Color(0xFFFDF6F0);
  static const cardRose = Color(0xFFFDE8E8);
  static const cardLavender = Color(0xFFEDE4F5);
  static const cardMint = Color(0xFFE0F5EE);
  static const cardPeach = Color(0xFFFFEDD8);
  static const cardYellow = Color(0xFFFFF5CC);
  static const cardBlue = Color(0xFFDDEEFF);

  // Vurgu renkler
  static const primaryPink = Color(0xFFE8446A);       // güçlü rose-red
  static const primaryPurple = Color(0xFF9B5DE5);     // vibrant lavender
  static const accentCoral = Color(0xFFFF6B6B);       // canlı mercan
  static const accentGold = Color(0xFFFFBE0B);        // parlak sarı-altın
  static const accentMint = Color(0xFF06D6A0);        // taze yeşil
  static const accentBlue = Color(0xFF4CC9F0);        // sky blue

  // Koyu tonlar
  static const darkBrown = Color(0xFF2D1B3D);         // koyu mor-siyah
  static const darkPink = Color(0xFFC1254A);

  // Metin
  static const textPrimary = Color(0xFF1E1028);
  static const textSecondary = Color(0xFF7B5EA7);
  static const textLight = Color(0xFFB8A0CC);

  // Nav
  static const navBar = Color(0xFFFFFFFF);
  static const navActive = Color(0xFFE8446A);

  // Tag
  static const tagAI = Color(0xFF9B5DE5);

  static const white = Colors.white;
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.light(
          primary: AppColors.primaryPink,
          secondary: AppColors.primaryPurple,
          surface: AppColors.cardRose,
        ),
        textTheme: GoogleFonts.dmSansTextTheme().copyWith(
          displayLarge: GoogleFonts.playfairDisplay(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
          headlineMedium: GoogleFonts.playfairDisplay(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          bodyLarge: GoogleFonts.dmSans(
            fontSize: 15,
            color: AppColors.textPrimary,
          ),
          bodyMedium: GoogleFonts.dmSans(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
        useMaterial3: true,
      );
}
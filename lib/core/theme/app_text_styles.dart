import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:buffalotrailslots/core/theme/app_colors.dart';

/// Global text style system for the entire app.
/// Uses Google Fonts with fallbacks for missing fonts.
class AppTextStyles {
  AppTextStyles._();

  // Title style - bold, game-like, for onboarding titles
  static TextStyle get title => GoogleFonts.roboto(
        fontSize: 32,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.2,
        color: AppColors.textPrimary,
        height: 1.2,
      );

  // Description style - for onboarding descriptions
  static TextStyle get description => GoogleFonts.roboto(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.3,
        color: AppColors.textPrimary,
        height: 1.4,
      );

  // Button style - bold, uppercase for primary buttons
  static TextStyle get button => GoogleFonts.roboto(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.5,
        color: AppColors.textPrimary,
      );

  // Footer link style - smaller, secondary color
  static TextStyle get footerLink => GoogleFonts.roboto(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.2,
        color: AppColors.onboardingFooterText,
      );
}

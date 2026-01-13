import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:buffalotrailslots/core/theme/app_colors.dart';

/// Global text style system for the entire app.
/// Uses Google Fonts with fallbacks for missing fonts.
class AppTextStyles {
  AppTextStyles._();

  /// Helper to get game-style font with fallbacks
  /// Tries: Luckiest Guy -> Bungee -> Baloo 2
  static TextStyle _getGameFont({
    required double fontSize,
    required FontWeight fontWeight,
    required double letterSpacing,
    required Color color,
    double? height,
  }) {
    // Use Luckiest Guy (most game-style), with fallback to Bungee, then Baloo 2
    // GoogleFonts handles font loading automatically
    return GoogleFonts.bungee(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      color: color,
      height: height,
      // Fallback chain is handled by Google Fonts package
    );
  }

  /// Helper to get rounded font for descriptions
  /// Uses Baloo 2 for friendly rounded feel
  static TextStyle _getRoundedFont({
    required double fontSize,
    required FontWeight fontWeight,
    required double letterSpacing,
    required Color color,
    double? height,
  }) {
    // Use Baloo 2 for friendly rounded feel
    return GoogleFonts.montserrat(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      color: color,
      height: height,
    );
  }
  static TextStyle _getRoundedPrivacyFont({
    required double fontSize,
    required FontWeight fontWeight,
    required double letterSpacing,
    required Color color,
    double? height,
  }) {
    // Use Baloo 2 for friendly rounded feel
    return GoogleFonts.baloo2(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      color: color,
      height: height,
    );
  }

  /// Onboarding title style - bold, chunky, game-style, all caps
  /// BUFFALO TRAIL SLOTS
  static TextStyle get onboardingTitle => _getGameFont(
        fontSize: 36,
        fontWeight: FontWeight.w900,
        letterSpacing: 2.5,
        color: AppColors.onboardingTitleText,
        height: 1.1,
      ).copyWith(
        // Dark outline/shadow for strong contrast against dark background
        shadows: [
          // Main dark shadow/outline
          Shadow(
            offset: const Offset(-1, -1),
            blurRadius: 0,
            color: Colors.black.withOpacity(0.8),
          ),
          Shadow(
            offset: const Offset(1, -1),
            blurRadius: 0,
            color: Colors.black.withOpacity(0.8),
          ),
          Shadow(
            offset: const Offset(-1, 1),
            blurRadius: 0,
            color: Colors.black.withOpacity(0.8),
          ),
          Shadow(
            offset: const Offset(1, 1),
            blurRadius: 0,
            color: Colors.black.withOpacity(0.8),
          ),
          // Soft blur shadow for depth
          Shadow(
            offset: const Offset(0, 2),
            blurRadius: 6,
            color: Colors.black.withOpacity(0.5),
          ),
        ],
      );

  /// Onboarding description style - friendly, rounded, readable
  static TextStyle get onboardingDescription => _getRoundedFont(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.43,
        color: AppColors.onboardingDescriptionText,
        // height: 1.6,
      );

  /// Button text style - bold, white, uppercase
  /// CONTINUE
  static TextStyle get button => _getGameFont(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.38,
        color: Colors.white,
        // height: 1.0,
      );

  /// Footer link style - small, subtle, low emphasis
  static TextStyle get onboardingFooter => _getRoundedPrivacyFont(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.06,
        color: AppColors.onboardingFooterText,
        height: 1.4,
      );

  // Legacy styles (for backward compatibility)
  static TextStyle get title => onboardingTitle;
  static TextStyle get description => onboardingDescription;
  static TextStyle get footerLink => onboardingFooter;
}

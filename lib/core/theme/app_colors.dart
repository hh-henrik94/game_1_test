import 'package:flutter/material.dart';

/// Global color system for the entire app.
/// Uses semantic color names for easy maintenance and future dark mode support.
class AppColors {
  AppColors._();

  // Background colors
  static const Color background = Color(0xFF1A1A1A);
  static const Color surface = Color(0xFF2D2D2D);

  // Primary colors
  static const Color primary = Color(0xFF8B5CF6);
  static const Color primaryButton = Color(0xFF9D6DFF);

  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB8B8B8);

  // UI element colors
  static const Color divider = Color(0xFF3A3A3A);
  static const Color shadow = Color(0x40000000);

  // Onboarding specific colors (from design)
  static const Color onboardingBackground = Color(0xFF68321A); // Dark brown panel
  
  // Text colors - warm off-white / light beige (not pure white)
  static const Color onboardingTitleText = Color(0xFFF5E6D3); // Warm off-white / light beige
  static const Color onboardingTitleOutline = Color(0xFF441703); // Thick brown outline color
  static const Color onboardingDescriptionText = Color(0xFFE8D5C0); // Slightly darker warm beige
  
  // Button colors - purple gradient
  static const Color onboardingButton = Color(0xFF9D6DFF); // Deeper purple (bottom/right)
  static const Color onboardingButtonGradient = Color(0xFFB794F6); // Lighter purple (top/left)
  
  // Footer text color
  static const Color onboardingFooterText = Color(0xFFD5835F); // Light brown footer text
}

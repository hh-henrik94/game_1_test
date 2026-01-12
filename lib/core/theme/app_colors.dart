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
  static const Color onboardingBackground = Color(0xFF3A2A1F); // Dark brown panel
  static const Color onboardingButton = Color(0xFF9D6DFF); // Purple button
  static const Color onboardingButtonGradient = Color(0xFFB794F6); // Lighter purple for gradient
  static const Color onboardingFooterText = Color(0xFF8B7355); // Light brown footer text
}

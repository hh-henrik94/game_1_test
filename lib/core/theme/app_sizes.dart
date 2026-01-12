/// Global sizing constants for consistent UI spacing and dimensions.
class AppSizes {
  AppSizes._();

  // Padding
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;

  // Border radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;

  // Button
  static const double buttonHeight = 58.0; // 56-60 range, using 58
  static const double buttonBorderRadius = 29.0; // Pill shape (half of height)
  static const double onboardingButtonBorderRadius = 29.0; // Very large radius for pill shape

  // Onboarding specific
  static const double onboardingHorizontalPadding = 24.0;
  static const double onboardingVerticalPadding = 24.0;
  static const double onboardingButtonPadding = 20.0;
  static const double onboardingTextSpacing = 8.0; // Increased spacing between title and description
  static const double onboardingButtonSpacing = 12.0; // Spacing before button
}

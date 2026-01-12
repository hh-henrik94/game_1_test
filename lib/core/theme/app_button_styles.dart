import 'package:flutter/material.dart';
import 'package:buffalotrailslots/core/theme/app_colors.dart';
import 'package:buffalotrailslots/core/theme/app_sizes.dart';
import 'package:buffalotrailslots/core/theme/app_text_styles.dart';

/// Custom button styles for the app.
/// Provides game-style, premium button widgets.
class AppButtonStyles {
  AppButtonStyles._();

  /// Primary button widget - large pill-shaped, purple gradient, glossy feel
  /// 
  /// Usage:
  /// ```dart
  /// AppButtonStyles.primary(
  ///   text: 'CONTINUE',
  ///   onPressed: () {},
  /// )
  /// ```
  static Widget primary({
    required String text,
    required VoidCallback onPressed,
    double? width,
    double height = AppSizes.buttonHeight,
  }) {
    return _PrimaryButton(
      text: text,
      onPressed: onPressed,
      width: width,
      height: height,
    );
  }
}

/// Custom primary button widget with premium game-style design.
class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.text,
    required this.onPressed,
    this.width,
    required this.height,
  });

  final String text;
  final VoidCallback onPressed;
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(
      AppSizes.onboardingButtonBorderRadius,
    );

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width ?? double.infinity,
        height: height,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.onboardingButtonGradient, // Lighter purple (top/left)
              AppColors.onboardingButton, // Deeper purple (bottom/right)
            ],
          ),
          borderRadius: borderRadius,
          boxShadow: [
            // Stronger shadow under button for more depth (premium feel)
            BoxShadow(
              color: Colors.black.withOpacity(0.35),
              offset: const Offset(0, 4),
              blurRadius: 12,
              spreadRadius: 0,
            ),
            // Additional subtle shadow for depth
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              offset: const Offset(0, 2),
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: borderRadius,
            // Add slight highlight effect on tap
            child: Container(
              decoration: BoxDecoration(
                borderRadius: borderRadius,
                // Stronger inner highlight for more glossy/premium feel
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.25), // Top highlight (stronger)
                    Colors.white.withOpacity(0.1), // Middle
                    Colors.transparent, // Bottom
                  ],
                  stops: const [0.0, 0.2, 0.5],
                ),
              ),
              child: Center(
                child: Text(
                  text.toUpperCase(), // Ensure all caps
                  style: AppTextStyles.button,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

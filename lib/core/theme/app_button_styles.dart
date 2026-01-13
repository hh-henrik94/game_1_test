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
      // Outer shadow (premium, but clean)
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.30),
          offset: const Offset(0, 10),
          blurRadius: 18,
        ),
      ],
      borderRadius: borderRadius,
    ),
    child: ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        // 🔹 Gradient BORDER (4px) — как в Figma
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
            colors: [
              Color(0xFF6B0089), // #6B0089
              Color(0xFFBB02DF), // #BB02DF
            ],
          ),
        ),
        padding: const EdgeInsets.all(4), // <-- 4px border
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
            (borderRadius.topLeft.x) - 4,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(
                (borderRadius.topLeft.x) - 4,
              ),
              child: Container(
                // 🔹 Inner fill gradient (NO glossy overlay)
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.onboardingButtonGradient,
                      AppColors.onboardingButton,
                    ],
                  ),
                ),
                child: Center(
                  child: Text(
                    text.toUpperCase(),
                    style: AppTextStyles.button,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  ),
);

  }
}

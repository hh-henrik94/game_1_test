import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:buffalotrailslots/core/theme/app_colors.dart';

/// Multi-layer outlined title text widget.
/// Renders text with: shadow layer, thick brown outline, warm beige fill.
class OutlinedTitleText extends StatelessWidget {
  const OutlinedTitleText({
    super.key,
    required this.text,
    this.fontSize = 36,
    this.letterSpacing = 2.5,
    this.height = 1.1,
    this.textAlign = TextAlign.center,
  });

  final String text;
  final double fontSize;
  final double letterSpacing;
  final double height;
  final TextAlign textAlign;

  /// Gets the game-style font (Luckiest Guy -> Bungee -> Baloo 2)
  static TextStyle _getGameFont({
    required double fontSize,
    required double letterSpacing,
    required double height,
  }) {
    return GoogleFonts.luckiestGuy(
      fontSize: fontSize,
      fontWeight: FontWeight.w900,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = _getGameFont(
      fontSize: fontSize,
      letterSpacing: letterSpacing,
      height: height,
    );

    return Stack(
      alignment: Alignment.center,
      children: [
        // Layer A: Shadow (dark, small offset down, blur)
        // Render shadow layer first (behind everything)
        Transform.translate(
          offset: const Offset(0, 3), // Small offset down
          child: Text(
            text,
            style: baseStyle.copyWith(
              color: Colors.black.withOpacity(0.5), // Dark shadow color
              shadows: [
                Shadow(
                  offset: const Offset(0, 0),
                  blurRadius: 8,
                  color: Colors.black.withOpacity(0.6),
                ),
              ],
            ),
            textAlign: textAlign,
          ),
        ),
        // Layer B: Stroke/Outline (thick brown outline)
        Text(
          text,
          style: baseStyle.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 10 // Thick outline (noticeably thick)
              ..color = AppColors.onboardingTitleOutline, // Brown outline color
          ),
          textAlign: textAlign,
        ),
        // Layer C: Fill (warm beige, no stroke)
        Text(
          text,
          style: baseStyle.copyWith(
            color: AppColors.onboardingTitleText, // Warm beige fill
          ),
          textAlign: textAlign,
        ),
      ],
    );
  }
}

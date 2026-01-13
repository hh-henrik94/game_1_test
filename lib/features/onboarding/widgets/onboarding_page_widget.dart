import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:buffalotrailslots/core/theme/app_colors.dart';
import 'package:buffalotrailslots/core/theme/app_sizes.dart';
import 'package:buffalotrailslots/core/theme/app_text_styles.dart';
import 'package:buffalotrailslots/core/theme/app_button_styles.dart';
import 'package:buffalotrailslots/gen/assets.gen.dart';
import 'package:buffalotrailslots/features/onboarding/models/onboarding_page_model.dart';
import 'package:buffalotrailslots/features/onboarding/widgets/rotating_rays_widget.dart';

/// Individual onboarding page widget.
/// Displays background image, foreground image, text content, and button.
class OnboardingPageWidget extends StatelessWidget {
  const OnboardingPageWidget({
    super.key,
    required this.pageModel,
    required this.onContinue,
    required this.index,
    this.isActive = true,
  });

  final OnboardingPageModel pageModel;
  final VoidCallback onContinue;
  final int index;
  final bool isActive;

  /// Builds title image widget.
  /// Uses PNG title assets with crisp rendering and responsive sizing.
  Widget _buildTitleImage(BuildContext context, AssetGenImage titleImage) {
    final screenSize = MediaQuery.of(context).size;
    // Responsive width: min(screenWidth * 0.82, maxWidthLimit)
    // Using 400 as max width limit for larger screens
    final maxWidth = math.min(screenSize.width * 0.82, 400.0);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth,
        ),
        child: titleImage.image(
          filterQuality: FilterQuality.high, // Crisp, no blur
          fit: BoxFit.contain, // Preserve aspect ratio, never stretch
          alignment: Alignment.center,
          semanticLabel: 'Onboarding title',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final safeArea = MediaQuery.of(context).padding;
     Widget widget = SizedBox();
    switch (index) {
      case 0:
        widget = Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal:0,
            ).copyWith(bottom: 0),
            child: pageModel.foregroundImage.image(fit: BoxFit.contain),
          ),
        );
        break;
      case 1:
        widget = Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 12.0,
            ).copyWith(bottom: 300),
            child: pageModel.foregroundImage.image(fit: BoxFit.contain),
          ),
        );
        break;
      case 2:
        widget = Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 12.0,
            ).copyWith(bottom: 350),
            child: pageModel.foregroundImage.image(fit: BoxFit.contain),
          ),
        );
        break;
      case 3:
        widget = Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.onboardingHorizontalPadding,
            ).copyWith(bottom: 160),
            child: pageModel.foregroundImage.image(fit: BoxFit.contain),
          ),
        );
        break;
    }

    final screenSize = MediaQuery.of(context).size;
    final raysSize = math.max(screenSize.width, screenSize.height) * 2.0;

    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        // Background image - fullscreen
        Positioned.fill(
          bottom: 316,
          child: pageModel.backgroundImage.image(fit: BoxFit.cover),
        ),
        // Rotating rays - behind main illustration, clipped to page bounds
        Padding(
          padding: const EdgeInsets.only(bottom: 300.0),
          child: ClipRect(
            child: IgnorePointer(
              child: Center(
                child: SizedBox(
                  width: raysSize,
                  height: raysSize,
                  child: RotatingRaysWidget(
                    opacity: 0.18,
                    rotationDuration: const Duration(seconds: 22),
                    rayCount: 56,
                    isActive: isActive,
                  ),
                ),
              ),
            ),
          ),
        ),
        // Main illustration (foreground image)
        widget,
        // Center(
        //   child: Padding(
        //     padding: EdgeInsets.symmetric(
        //       horizontal: AppSizes.onboardingHorizontalPadding,
        //     ).copyWith(bottom: 160),
        //     child: pageModel.foregroundImage.image(fit: BoxFit.contain),
        //   ),
        // ),
        // Content
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Spacer to push content down
            // Expanded(
            //   child: Center(
            //     child: Padding(
            //       padding: EdgeInsets.symmetric(
            //         horizontal: AppSizes.onboardingHorizontalPadding,
            //       ).copyWith(top: 120),
            //       child: pageModel.foregroundImage.image(fit: BoxFit.contain),
            //     ),
            //   ),
            // ),

            // Text block and button
            Container(
              height: 320,
              width: double.infinity,
              padding: EdgeInsets.only(
                left: AppSizes.onboardingHorizontalPadding,
                right: AppSizes.onboardingHorizontalPadding,
                top: AppSizes.onboardingVerticalPadding,
                bottom: safeArea.bottom + AppSizes.paddingM,
              ),
              decoration: const BoxDecoration(
                color: AppColors.onboardingBackground,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Title image - crisp PNG rendering
                  _buildTitleImage(context, pageModel.titleImage),

                  SizedBox(height: AppSizes.onboardingTextSpacing),

                  // Description - center-aligned, friendly, rounded
                  Text(
                    pageModel.description,
                    style: AppTextStyles.onboardingDescription,
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: AppSizes.onboardingButtonSpacing),

                  // Continue button - premium game-style pill button
                  AppButtonStyles.primary(
                    text: pageModel.buttonText,
                    onPressed: onContinue,
                  ),

                  SizedBox(height: AppSizes.paddingM),

                  // Footer links
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {
                          // TODO: Navigate to Terms of Use
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.paddingS,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Term of use',
                          style: AppTextStyles.onboardingFooter,
                        ),
                      ),
                      Text(' | ', style: AppTextStyles.onboardingFooter),
                      TextButton(
                        onPressed: () {
                          // TODO: Navigate to Privacy Policy
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.paddingS,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Privacy Policy',
                          style: AppTextStyles.onboardingFooter,
                        ),
                      ),
                      Text(' | ', style: AppTextStyles.onboardingFooter),
                      TextButton(
                        onPressed: () {
                          // TODO: Handle Restore
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.paddingS,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Restore',
                          style: AppTextStyles.onboardingFooter,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:buffalotrailslots/core/theme/app_colors.dart';
import 'package:buffalotrailslots/core/theme/app_sizes.dart';
import 'package:buffalotrailslots/core/theme/app_text_styles.dart';
import 'package:buffalotrailslots/core/theme/app_button_styles.dart';
import 'package:buffalotrailslots/features/onboarding/models/onboarding_page_model.dart';
import 'package:buffalotrailslots/features/onboarding/widgets/rotating_rays_widget.dart';
import 'package:buffalotrailslots/features/onboarding/widgets/outlined_title_text.dart';

/// Onboarding flow with fixed layout.
/// TOP zone changes with fast crossfade, BOTTOM zone stays fixed.
/// Navigation only via CONTINUE button (no swipe).
class OnboardingPageView extends StatefulWidget {
  const OnboardingPageView({
    super.key,
    required this.pages,
    this.onComplete,
  });

  final List<OnboardingPageModel> pages;
  final VoidCallback? onComplete;

  @override
  State<OnboardingPageView> createState() => _OnboardingPageViewState();
}

class _OnboardingPageViewState extends State<OnboardingPageView> {
  int _currentIndex = 0;

  void _handleContinue() {
    if (_currentIndex < widget.pages.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else {
      widget.onComplete?.call();
    }
  }

  OnboardingPageModel get _currentPage => widget.pages[_currentIndex];

  /// Builds title text, splitting "BUFFALO TRAIL SLOTS" into two lines
  /// Uses multi-layer outlined text for thick brown outline + warm beige fill
  Widget _buildTitleText(String title) {
    final upperTitle = title.toUpperCase();
    if (upperTitle.contains('SLOTS')) {
      final parts = upperTitle.split('SLOTS');
      final firstPart = parts[0].trim();
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          OutlinedTitleText(
            text: firstPart,
            fontSize: 36,
            letterSpacing: 2.5,
            height: 1.1,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          OutlinedTitleText(
            text: 'SLOTS',
            fontSize: 36 * 0.9, // Slightly smaller
            letterSpacing: 2.5,
            height: 1.1,
            textAlign: TextAlign.center,
          ),
        ],
      );
    }
    return OutlinedTitleText(
      text: upperTitle,
      fontSize: 36,
      letterSpacing: 2.5,
      height: 1.1,
      textAlign: TextAlign.center,
    );
  }

  /// Builds the TOP visual zone (background, rays, foreground image)
  /// This is wrapped in AnimatedSwitcher for fast fade transition
  Widget _buildTopVisualZone() {
    final screenSize = MediaQuery.of(context).size;
    final raysSize = math.max(screenSize.width, screenSize.height) * 2.0;

    // Build foreground image widget based on index (ORIGINAL positioning)
    Widget foregroundWidget;
    switch (_currentIndex) {
      case 0:
        foregroundWidget = Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0).copyWith(bottom: 0),
            child: _currentPage.foregroundImage.image(fit: BoxFit.contain),
          ),
        );
        break;
      case 1:
        foregroundWidget = Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0).copyWith(bottom: 300),
            child: _currentPage.foregroundImage.image(fit: BoxFit.contain),
          ),
        );
        break;
      case 2:
        foregroundWidget = Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0).copyWith(bottom: 350),
            child: _currentPage.foregroundImage.image(fit: BoxFit.contain),
          ),
        );
        break;
      case 3:
        foregroundWidget = Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.onboardingHorizontalPadding)
                .copyWith(bottom: 160),
            child: _currentPage.foregroundImage.image(fit: BoxFit.contain),
          ),
        );
        break;
      default:
        foregroundWidget = Center(
          child: _currentPage.foregroundImage.image(fit: BoxFit.contain),
        );
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150), // Fast transition (120-180ms)
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      child: Stack(
        key: ValueKey<int>(_currentIndex), // Key ensures proper animation
        clipBehavior: Clip.hardEdge,
        children: [
          // Background image - ORIGINAL positioning (bottom: 316)
          Positioned.fill(
            bottom: 290,
            child: _currentPage.backgroundImage.image(
              key: ValueKey('bg_$_currentIndex'),
              fit: BoxFit.cover,
            ),
          ),
          // Rotating rays - ORIGINAL positioning (bottom: 300.0)
          Padding(
            padding: const EdgeInsets.only(bottom: 300.0),
            child: ClipRect(
              child: IgnorePointer(
                child: Center(
                  child: SizedBox(
                    width: raysSize,
                    height: raysSize,
                    child: RotatingRaysWidget(
                      key: ValueKey('rays_$_currentIndex'),
                      opacity: 0.18,
                      rotationDuration: const Duration(seconds: 22),
                      rayCount: 56,
                      isActive: true,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Foreground image - ORIGINAL positioning
          KeyedSubtree(
            key: ValueKey('fg_$_currentIndex'),
            child: foregroundWidget,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final safeArea = MediaQuery.of(context).padding;

    // ORIGINAL layout structure - Stack with exact same layers and positioning
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        // TOP ZONE - visual area that changes with fast fade
        _buildTopVisualZone(),

        // BOTTOM ZONE - fixed panel (ORIGINAL structure, stays mounted)
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Text block and button - ORIGINAL structure
            Container(
              height: 320, // ORIGINAL height
              width: double.infinity,
              padding: EdgeInsets.only(
                left: AppSizes.onboardingHorizontalPadding,
                right: AppSizes.onboardingHorizontalPadding,
                top: AppSizes.onboardingVerticalPadding,
                bottom: safeArea.bottom + AppSizes.paddingM,
              ),
              decoration:  BoxDecoration(
                color: AppColors.onboardingBackground,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppSizes.buttonBorderRadius),
                  topRight: Radius.circular(AppSizes.buttonBorderRadius),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Title - updates instantly (no animation)
                  _buildTitleText(_currentPage.title),

                  SizedBox(height: AppSizes.onboardingTextSpacing),

                  // Description - updates instantly (no animation)
                  Text(
                    _currentPage.description,
                    style: AppTextStyles.onboardingDescription,
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: AppSizes.onboardingButtonSpacing),

                  // Continue button - updates instantly (no animation)
                  AppButtonStyles.primary(
                    text: _currentPage.buttonText,
                    onPressed: _handleContinue,
                  ),

                  SizedBox(height: AppSizes.paddingM),

                  // Footer links - always the same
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

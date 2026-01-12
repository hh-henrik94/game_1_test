import 'package:buffalotrailslots/gen/assets.gen.dart';

/// Model representing a single onboarding page.
/// Contains all data needed to render an onboarding page.
class OnboardingPageModel {
  const OnboardingPageModel({
    required this.backgroundImage,
    required this.foregroundImage,
    required this.title,
    required this.description,
    this.buttonText = 'CONTINUE',
  });

  final AssetGenImage backgroundImage;
  final AssetGenImage foregroundImage;
  final String title;
  final String description;
  final String buttonText;
}

/// Predefined onboarding pages data.
class OnboardingPages {
  OnboardingPages._();

  static List<OnboardingPageModel> get pages => [
        // Page 1 - Buffalo Trail Slots
        OnboardingPageModel(
          backgroundImage: Assets.images.onboarding.onb1Back,
          foregroundImage: Assets.images.onboarding.onb1,
          title: 'BUFFALO TRAIL SLOTS',
          description:
              'Ride across the wild prairies, spin the reels, and chase massive buffalo jackpots!',
          buttonText: 'CONTINUE',
        ),
        // Page 2 - Template (copy of page 1 for now)
        OnboardingPageModel(
          backgroundImage: Assets.images.onboarding.onb2Back,
          foregroundImage: Assets.images.onboarding.onb2,
          title: 'BUFFALO TRAIL SLOTS',
          description:
              'Ride across the wild prairies, spin the reels, and chase massive buffalo jackpots!',
          buttonText: 'CONTINUE',
        ),
        OnboardingPageModel(
          backgroundImage: Assets.images.onboarding.onb3Back,
          foregroundImage: Assets.images.onboarding.onb3,
          title: 'BUFFALO TRAIL SLOTS',
          description:
              'Ride across the wild prairies, spin the reels, and chase massive buffalo jackpots!',
          buttonText: 'CONTINUE',
        ),
        OnboardingPageModel(
          backgroundImage: Assets.images.onboarding.onb4Back,
          foregroundImage: Assets.images.onboarding.onb4,
          title: 'BUFFALO TRAIL SLOTS',
          description:
              'Ride across the wild prairies, spin the reels, and chase massive buffalo jackpots!',
          buttonText: 'Play',
        ),
      ];
}

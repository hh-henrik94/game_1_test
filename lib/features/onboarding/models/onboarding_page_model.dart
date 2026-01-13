import 'package:buffalotrailslots/gen/assets.gen.dart';

/// Model representing a single onboarding page.
/// Contains all data needed to render an onboarding page.
class OnboardingPageModel {
  const OnboardingPageModel({
    required this.backgroundImage,
    required this.foregroundImage,
    required this.titleImage,
    required this.description,
    this.buttonText = 'CONTINUE',
  });

  final AssetGenImage backgroundImage;
  final AssetGenImage foregroundImage;
  final AssetGenImage titleImage;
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
          titleImage: Assets.images.onboarding.onb1Title,
          description:
              'Ride across the wild prairies, spin the reels,\nand chase massive buffalo jackpots!',
          buttonText: 'CONTINUE',
        ),
        // Page 2
        OnboardingPageModel(
          backgroundImage: Assets.images.onboarding.onb2Back,
          foregroundImage: Assets.images.onboarding.onb2,
          titleImage: Assets.images.onboarding.onb2Title,
          description:
              'Place your bets, follow the tracks, and let\nthe buffalo herd guide you to big wins',
          buttonText: 'CONTINUE',
        ),
        // Page 3
        OnboardingPageModel(
          backgroundImage: Assets.images.onboarding.onb3Back,
          foregroundImage: Assets.images.onboarding.onb3,
          titleImage: Assets.images.onboarding.onb3Title,
          description:
              'Thousands of gamers are already having\nfun with our games',
          buttonText: 'CONTINUE',
        ),
        // Page 4
        OnboardingPageModel(
          backgroundImage: Assets.images.onboarding.onb4Back,
          foregroundImage: Assets.images.onboarding.onb4,
          titleImage: Assets.images.onboarding.onb4Title,
          description:
              'Collect free coins, reach new levels and win\nhuge jackpots every day',
          buttonText: 'Play',
        ),
      ];
}

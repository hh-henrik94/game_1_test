import 'package:flutter/material.dart';
import 'package:buffalotrailslots/core/audio/app_audio_service.dart';
import 'package:buffalotrailslots/features/onboarding/models/onboarding_page_model.dart';
import 'package:buffalotrailslots/features/onboarding/onboarding_page_view.dart';
import 'package:buffalotrailslots/features/onboarding/flame/onboarding_flame_layer.dart';

/// Main onboarding screen.
/// Manages audio playback, optional Flame layer, and navigation.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with WidgetsBindingObserver {
  // Enable/disable Flame layer with this flag
  static const bool enableOnboardingFlame = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _startOnboarding();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopOnboarding();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    final audioService = AppAudioService.instance;

    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
        audioService.pause();
        break;
      case AppLifecycleState.resumed:
        audioService.resume();
        break;
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        break;
    }
  }

  Future<void> _startOnboarding() async {
    // Start background audio
    await AppAudioService.instance.playOnboardingLoop();
  }

  Future<void> _stopOnboarding() async {
    // Stop audio cleanly
    await AppAudioService.instance.stop();
  }

  void _handleOnboardingComplete() {
    // Stop audio when onboarding is finished
    AppAudioService.instance.stop();
    // TODO: Navigate to main app flow
    debugPrint('Onboarding complete - navigate to main app');
  }

  @override
  Widget build(BuildContext context) {
    final pages = OnboardingPages.pages;

    return Scaffold(
      body: Stack(
        children: [
          // Main onboarding content
          OnboardingPageView(
            pages: pages,
            onComplete: _handleOnboardingComplete,
          ),

          // Optional Flame animated layer (overlay)
          if (enableOnboardingFlame)
            const Positioned.fill(
              child: OnboardingFlameLayer(),
            ),
        ],
      ),
    );
  }
}

import 'dart:math';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:buffalotrailslots/features/onboarding/flame/components/floating_coin.dart';
import 'package:buffalotrailslots/features/onboarding/flame/components/sparkle_particle.dart';

/// Lightweight Flame game for decorative onboarding animations.
/// Renders particles, sparkles, and floating coins without blocking gestures.
class OnboardingFlameGame extends FlameGame {
  OnboardingFlameGame();

  final Random _random = Random();
  static const int _coinCount = 5;
  static const int _sparkleCount = 8;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    await _spawnDecorativeElements();
  }

  Future<void> _spawnDecorativeElements() async {
    final screenSize = size;

    // Spawn floating coins
    for (int i = 0; i < _coinCount; i++) {
      final x = _random.nextDouble() * screenSize.x;
      final y = _random.nextDouble() * screenSize.y * 0.6; // Upper 60% of screen
      final coinSize = 20.0 + _random.nextDouble() * 15.0;

      add(
        FloatingCoin(
          position: Vector2(x, y),
          size: coinSize,
        ),
      );
    }

    // Spawn sparkle particles
    for (int i = 0; i < _sparkleCount; i++) {
      final x = _random.nextDouble() * screenSize.x;
      final y = _random.nextDouble() * screenSize.y * 0.6; // Upper 60% of screen
      final sparkleSize = 8.0 + _random.nextDouble() * 6.0;

      add(
        SparkleParticle(
          position: Vector2(x, y),
          size: sparkleSize,
        ),
      );
    }
  }
}

/// Flutter widget wrapper for the Flame game layer.
/// Ensures gestures pass through to underlying widgets.
class OnboardingFlameLayer extends StatelessWidget {
  const OnboardingFlameLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      // Allow gestures to pass through
      ignoring: true,
      child: GameWidget<OnboardingFlameGame>.controlled(
        gameFactory: OnboardingFlameGame.new,
      ),
    );
  }
}

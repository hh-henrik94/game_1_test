import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flutter/material.dart';

/// Floating coin component for decorative effect.
/// Moves slowly across the screen with subtle rotation.
class FloatingCoin extends PositionComponent with HasGameRef {
  FloatingCoin({
    required Vector2 position,
    required double size,
  })  : _size = size,
        _random = Random(),
        super(position: position);

  final double _size;
  final Random _random;
  late Paint _paint;
  double _rotation = 0;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    size = Vector2.all(_size);

    // Gold coin color
    _paint = Paint()
      ..color = const Color(0xFFFFD700)
      ..style = PaintingStyle.fill;

    // Random initial rotation
    _rotation = _random.nextDouble() * 2 * pi;

    // Add floating animation
    _addFloatingEffect();
  }

  void _addFloatingEffect() {
    // Slow horizontal drift
    final driftDistance = 50.0 + _random.nextDouble() * 100.0;
    final driftDuration = 3.0 + _random.nextDouble() * 2.0;

    add(
      MoveByEffect(
        Vector2(driftDistance, 0),
        EffectController(
          duration: driftDuration,
          alternate: true,
          infinite: true,
        ),
      ),
    );

    // Slow vertical float
    final floatDistance = 30.0 + _random.nextDouble() * 40.0;
    final floatDuration = 2.0 + _random.nextDouble() * 1.5;

    add(
      MoveByEffect(
        Vector2(0, -floatDistance),
        EffectController(
          duration: floatDuration,
          alternate: true,
          infinite: true,
        ),
      ),
    );

    // Subtle rotation
    add(
      RotateEffect.by(
        _random.nextDouble() * 0.5 - 0.25,
        EffectController(
          duration: 2.0 + _random.nextDouble() * 1.0,
          alternate: true,
          infinite: true,
        ),
      ),
    );
  }

  @override
  void render(Canvas canvas) {
    canvas.save();
    canvas.translate(size.x / 2, size.y / 2);
    canvas.rotate(_rotation);

    // Draw coin as a circle with inner circle for depth
    canvas.drawCircle(
      Offset.zero,
      _size / 2,
      _paint,
    );

    // Inner highlight
    final highlightPaint = Paint()
      ..color = const Color(0xFFFFF8DC)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(-_size / 6, -_size / 6),
      _size / 3,
      highlightPaint,
    );

    canvas.restore();
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Subtle rotation update
    _rotation += dt * 0.5;
  }
}

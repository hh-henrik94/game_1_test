import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

/// Sparkle particle component for subtle decorative effect.
/// Twinkles and fades in and out.
class SparkleParticle extends PositionComponent with HasGameRef {
  SparkleParticle({
    required Vector2 position,
    required double size,
  })  : _size = size,
        _random = Random(),
        _opacity = 1.0,
        super(position: position);

  final double _size;
  final Random _random;
  late Paint _paint;
  double _opacity;

  @override
  Future<void> onLoad() async {
    super.onLoad();
    size = Vector2.all(_size);

    // White/yellow sparkle color
    _paint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill;

    // Fade in/out animation
    _addFadeEffect();
  }

  void _addFadeEffect() {
    _fadeDuration = 1.0 + _random.nextDouble() * 1.5;
    _time = _random.nextDouble() * _fadeDuration * 2;
  }

  double _time = 0.0;
  double _fadeDuration = 0.0;

  @override
  void update(double dt) {
    super.update(dt);
    // Update opacity using time-based animation
    _time += dt;
    if (_fadeDuration > 0) {
      final cycle = _time % (_fadeDuration * 2);
      if (cycle < _fadeDuration) {
        _opacity = cycle / _fadeDuration;
      } else {
        _opacity = 2 - (cycle / _fadeDuration);
      }
    }
  }

  @override
  void render(Canvas canvas) {
    canvas.save();

    // Draw sparkle as a small cross/star
    final center = Offset(size.x / 2, size.y / 2);

    // Main cross
    final linePaint = Paint()
      ..color = _paint.color.withOpacity(_opacity)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(center.dx - _size / 2, center.dy),
      Offset(center.dx + _size / 2, center.dy),
      linePaint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - _size / 2),
      Offset(center.dx, center.dy + _size / 2),
      linePaint,
    );

    // Center dot
    canvas.drawCircle(
      center,
      _size / 4,
      Paint()
        ..color = _paint.color.withOpacity(_opacity)
        ..style = PaintingStyle.fill,
    );

    canvas.restore();
  }
}

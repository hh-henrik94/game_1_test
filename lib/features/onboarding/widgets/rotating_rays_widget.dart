import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Beautiful rotating rays background effect.
/// Draws soft, premium radial rays that rotate continuously.
class RotatingRaysWidget extends StatefulWidget {
  const RotatingRaysWidget({
    super.key,
    this.opacity = 0.18,
    this.rotationDuration = const Duration(seconds: 22),
    this.rayCount = 56,
    this.isActive = true,
  });

  /// Opacity of the rays (0.12 - 0.25 recommended)
  final double opacity;

  /// Duration for one full rotation (20-25 seconds recommended)
  final Duration rotationDuration;

  /// Number of rays (48-64 recommended for dense look)
  final int rayCount;

  /// Whether this widget is active (controls animation via TickerMode)
  final bool isActive;

  @override
  State<RotatingRaysWidget> createState() => _RotatingRaysWidgetState();
}

class _RotatingRaysWidgetState extends State<RotatingRaysWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.rotationDuration,
      vsync: this,
    )..repeat();

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TickerMode(
      enabled: widget.isActive,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _rotationAnimation,
          builder: (context, child) {
            return CustomPaint(
              painter: RotatingRaysPainter(
                rotation: _rotationAnimation.value,
                opacity: widget.opacity,
                rayCount: widget.rayCount,
              ),
              size: Size.infinite,
            );
          },
        ),
      ),
    );
  }
}

/// Custom painter that draws soft radial rays with gradients.
class RotatingRaysPainter extends CustomPainter {
  RotatingRaysPainter({
    required this.rotation,
    this.opacity = 0.18,
    this.rayCount = 56,
  });

  final double rotation;
  final double opacity;
  final int rayCount;

  double get _rayAngle => 2 * math.pi / rayCount;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = math.max(size.width, size.height) * 1.5;

    // Soft white/light cyan color
    final rayColor = Color.lerp(
      const Color(0xFFFFFFFF), // Soft white
      const Color(0xFFE0F7FA), // Light cyan
      0.3,
    )!.withOpacity(opacity);

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Draw alternating rays (ray + gap pattern)
    for (int i = 0; i < rayCount; i++) {
      final angle = _rayAngle * i + rotation;
      final isLightRay = i % 2 == 0;

      if (isLightRay) {
        // Draw a soft ray with gradient
        _drawSoftRay(
          canvas,
          center,
          angle,
          maxRadius,
          rayColor,
          paint,
        );
      }
      // Skip transparent gaps (alternating pattern)
    }
  }

  /// Draws a single soft ray with smooth gradient edges.
  void _drawSoftRay(
    Canvas canvas,
    Offset center,
    double angle,
    double maxRadius,
    Color baseColor,
    Paint paint,
  ) {
    // Ray width (wider for more visible effect)
    final rayWidth = _rayAngle * 0.9;

    // Inner radius (start slightly away from center for smoother look)
    final innerRadius = maxRadius * 0.06;

    // Calculate angles for ray edges
    final angle1 = angle - rayWidth / 2;
    final angle2 = angle + rayWidth / 2;

    // Use linear gradient along the ray's direction for smooth fade
    // The gradient goes from center outward along the ray
    final rayDirection = Offset(math.cos(angle), math.sin(angle));

    final gradient = LinearGradient(
      begin: Alignment(
        -rayDirection.dx,
        -rayDirection.dy,
      ),
      end: Alignment(
        rayDirection.dx,
        rayDirection.dy,
      ),
      colors: [
        baseColor.withOpacity(0.0), // Transparent at center
        baseColor.withOpacity(opacity * 0.4), // Fade in
        baseColor.withOpacity(opacity * 0.85), // Peak opacity
        baseColor.withOpacity(opacity * 0.65), // Fade out
        baseColor.withOpacity(0.0), // Transparent at outer edge
      ],
      stops: const [0.0, 0.15, 0.5, 0.85, 1.0],
    );

    paint.shader = gradient.createShader(
      Rect.fromLTWH(
        center.dx - maxRadius,
        center.dy - maxRadius,
        maxRadius * 2,
        maxRadius * 2,
      ),
    );

    // Draw main ray with soft edges using anti-aliasing
    _drawRayPath(
      canvas,
      center,
      angle1,
      angle2,
      innerRadius,
      maxRadius,
      paint,
    );

    // Draw a slightly wider, more transparent layer for extra softness on edges
    final softRayWidth = rayWidth * 1.25;
    final softAngle1 = angle - softRayWidth / 2;
    final softAngle2 = angle + softRayWidth / 2;

    paint.shader = LinearGradient(
      begin: Alignment(
        -rayDirection.dx,
        -rayDirection.dy,
      ),
      end: Alignment(
        rayDirection.dx,
        rayDirection.dy,
      ),
      colors: [
        baseColor.withOpacity(0.0),
        baseColor.withOpacity(opacity * 0.15),
        baseColor.withOpacity(opacity * 0.3),
        baseColor.withOpacity(opacity * 0.2),
        baseColor.withOpacity(0.0),
      ],
      stops: const [0.0, 0.2, 0.5, 0.8, 1.0],
    ).createShader(
      Rect.fromLTWH(
        center.dx - maxRadius,
        center.dy - maxRadius,
        maxRadius * 2,
        maxRadius * 2,
      ),
    );

    _drawRayPath(
      canvas,
      center,
      softAngle1,
      softAngle2,
      innerRadius,
      maxRadius,
      paint,
    );

    paint.shader = null;
  }

  /// Helper method to draw a ray path.
  void _drawRayPath(
    Canvas canvas,
    Offset center,
    double angle1,
    double angle2,
    double innerRadius,
    double maxRadius,
    Paint paint,
  ) {
    final path = Path();

    // Inner points
    final innerPoint1 = Offset(
      center.dx + 1 * math.cos(angle1),
      center.dy + 1 * math.sin(angle1),
    );
    final innerPoint2 = Offset(
      center.dx + 1 * math.cos(angle2),
      center.dy + 1 * math.sin(angle2),
    );

    // Outer points
    final outerPoint1 = Offset(
      center.dx + maxRadius * math.cos(angle1),
      center.dy + maxRadius * math.sin(angle1),
    );
    final outerPoint2 = Offset(
      center.dx + maxRadius * math.cos(angle2),
      center.dy + maxRadius * math.sin(angle2),
    );

    // Build path
    path.moveTo(innerPoint1.dx, innerPoint1.dy);
    path.lineTo(outerPoint1.dx, outerPoint1.dy);
    path.lineTo(outerPoint2.dx, outerPoint2.dy);
    path.lineTo(innerPoint2.dx, innerPoint2.dy);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(RotatingRaysPainter oldDelegate) {
    return oldDelegate.rotation != rotation ||
        oldDelegate.opacity != opacity ||
        oldDelegate.rayCount != rayCount;
  }
}

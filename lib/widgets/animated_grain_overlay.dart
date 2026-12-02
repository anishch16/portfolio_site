import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Static film grain — no ticker (was a major web jank source).
class AnimatedGrainOverlay extends StatelessWidget {
  final double opacity;

  const AnimatedGrainOverlay({super.key, this.opacity = 0.016});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _StaticGrainPainter(opacity: opacity),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _StaticGrainPainter extends CustomPainter {
  final double opacity;

  _StaticGrainPainter({required this.opacity});

  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(42);
    final paint = Paint()..style = PaintingStyle.fill;
    final count = (size.width * size.height / 22000).clamp(20, 70).toInt();
    for (var i = 0; i < count; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      paint.color =
          Colors.white.withValues(alpha: opacity * (0.4 + random.nextDouble()));
      canvas.drawRect(Rect.fromLTWH(x, y, 1, 1), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StaticGrainPainter oldDelegate) =>
      oldDelegate.opacity != opacity;
}

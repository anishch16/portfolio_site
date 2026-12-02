import 'package:flutter/material.dart';

/// Official Flutter logo mark (brand path, viewBox 0 0 24 24).
class FlutterLogoMark extends StatelessWidget {
  final double size;

  const FlutterLogoMark({super.key, this.size = 48});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: const CustomPaint(painter: FlutterLogoMarkPainter()),
    );
  }
}

class FlutterLogoMarkPainter extends CustomPainter {
  const FlutterLogoMarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const vb = 24.0;
    canvas.save();
    canvas.scale(size.width / vb, size.height / vb);

    // Upper / primary wing
    final upper = Path()
      ..moveTo(14.314, 0)
      ..lineTo(2.3, 12)
      ..lineTo(6, 15.7)
      ..lineTo(21.684, 0.013)
      ..lineTo(14.327, 0.013)
      ..close();

    // Lower wing
    final lower = Path()
      ..moveTo(14.328, 11.072)
      ..lineTo(7.857, 17.53)
      ..lineTo(14.327, 24)
      ..lineTo(21.7, 24)
      ..lineTo(15.24, 17.532)
      ..lineTo(21.7, 11.072)
      ..close();

    canvas.drawPath(upper, Paint()..color = const Color(0xFF5CC4F0));
    canvas.drawPath(lower, Paint()..color = const Color(0xFF01579B));
    // Middle bar emphasis (official mark has layered blues)
    canvas.drawPath(
      Path()
        ..moveTo(7.857, 17.53)
        ..lineTo(14.327, 24)
        ..lineTo(15.24, 17.532)
        ..lineTo(7.857, 17.53)
        ..close(),
      Paint()..color = const Color(0xFF027DFD),
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

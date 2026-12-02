import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';
import 'package:portfolio_site/data/portfolio_data.dart';
import 'package:portfolio_site/widgets/flutter_logo_mark.dart';
import 'package:portfolio_site/widgets/visibility_pause.dart';

/// Chip orbit with Flutter logo nucleus. Pauses off-screen and while [paused].
class HeroTechOrbit extends StatefulWidget {
  final bool paused;

  const HeroTechOrbit({super.key, this.paused = false});

  @override
  State<HeroTechOrbit> createState() => _HeroTechOrbitState();
}

class _HeroTechOrbitState extends State<HeroTechOrbit>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _inView = true;

  static const _icons = <IconData>[
    Icons.code,
    Icons.phone_android_outlined,
    Icons.cloud_outlined,
    Icons.account_tree_outlined,
    Icons.api_outlined,
    Icons.storage_outlined,
    Icons.architecture_outlined,
    Icons.notifications_active_outlined,
  ];

  bool get _shouldRun {
    final reduce = WidgetsBinding
        .instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    return !reduce && !widget.paused && _inView;
  }

  void _sync() {
    if (_shouldRun) {
      if (!_controller.isAnimating) _controller.repeat();
    } else if (_controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 36),
    );
    if (_shouldRun) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant HeroTechOrbit oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    const labels = PortfolioData.orbitLabels;
    const softShadows = !kIsWeb;

    return VisibilityPause(
      onVisibility: (visible) {
        _inView = visible;
        _sync();
      },
      child: RepaintBoundary(
        child: AspectRatio(
          aspectRatio: 1,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final t = _controller.value * 2 * math.pi;
              return LayoutBuilder(
                builder: (context, constraints) {
                  final size = constraints.biggest.shortestSide;
                  final cx = constraints.maxWidth / 2;
                  final cy = constraints.maxHeight / 2;
                  final rx = size * 0.42;
                  final ry = size * 0.18;
                  const tilt = -0.55;

                  final nodes = <_OrbitNode>[];
                  for (var i = 0; i < labels.length; i++) {
                    final angle = t + (i / labels.length) * 2 * math.pi;
                    final x = math.cos(angle) * rx;
                    final z = math.sin(angle);
                    final y = math.sin(angle) * ry;
                    final depth = (z + 1) / 2;
                    nodes.add(
                      _OrbitNode(
                        label: labels[i],
                        icon: _icons[i % _icons.length],
                        x: cx + x,
                        y: cy + y * math.cos(tilt) - z * size * 0.08,
                        depth: depth,
                        scale: 0.72 + depth * 0.45,
                        opacity: 0.35 + depth * 0.65,
                      ),
                    );
                  }
                  nodes.sort((a, b) => a.depth.compareTo(b.depth));

                  return Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.0012)
                      ..rotateX(0.42)
                      ..rotateZ(-0.08),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CustomPaint(
                          size: Size(
                            constraints.maxWidth,
                            constraints.maxHeight,
                          ),
                          painter: _OrbitGuidePainter(
                            color: AppColors.line(brightness),
                            accent: AppColors.accent.withValues(alpha: 0.4),
                            phase: t,
                          ),
                        ),
                        for (final node in nodes.where((n) => n.depth < 0.5))
                          _buildChip(node, brightness, softShadows),
                        Center(child: child),
                        for (final node in nodes.where((n) => n.depth >= 0.5))
                          _buildChip(node, brightness, softShadows),
                      ],
                    ),
                  );
                },
              );
            },
            child: _FlutterNucleus(
              size: MediaQuery.sizeOf(context).width < 700 ? 72 : 96,
              softShadow: softShadows,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChip(_OrbitNode node, Brightness brightness, bool softShadows) {
    return Positioned(
      left: node.x - 40,
      top: node.y - 18,
      child: Opacity(
        opacity: node.opacity.clamp(0.25, 1.0),
        child: Transform.scale(
          scale: node.scale,
          child: _OrbitChip(
            label: node.label,
            icon: node.icon,
            brightness: brightness,
            elevated: node.depth > 0.55,
            softShadow: softShadows,
          ),
        ),
      ),
    );
  }
}

class _OrbitNode {
  final String label;
  final IconData icon;
  final double x;
  final double y;
  final double depth;
  final double scale;
  final double opacity;

  const _OrbitNode({
    required this.label,
    required this.icon,
    required this.x,
    required this.y,
    required this.depth,
    required this.scale,
    required this.opacity,
  });
}

class _FlutterNucleus extends StatelessWidget {
  final double size;
  final bool softShadow;

  const _FlutterNucleus({required this.size, required this.softShadow});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            AppColors.accent.withValues(alpha: 0.28),
            AppColors.accent.withValues(alpha: 0.06),
            Colors.transparent,
          ],
        ),
        boxShadow: softShadow
            ? [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.28),
                  blurRadius: 20,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      alignment: Alignment.center,
      child: Container(
        width: size * 0.62,
        height: size * 0.62,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.surface(Theme.of(context).brightness),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        alignment: Alignment.center,
        child: FlutterLogoMark(size: size * 0.34),
      ),
    );
  }
}

class _OrbitChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Brightness brightness;
  final bool elevated;
  final bool softShadow;

  const _OrbitChip({
    required this.label,
    required this.icon,
    required this.brightness,
    required this.elevated,
    required this.softShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surface(brightness),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: elevated
              ? AppColors.accent.withValues(alpha: 0.55)
              : AppColors.line(brightness),
        ),
        boxShadow: softShadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: elevated ? 0.22 : 0.1),
                  blurRadius: elevated ? 12 : 6,
                  offset: Offset(0, elevated ? 6 : 3),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.accent),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.mono(AppColors.text(brightness), size: 10),
          ),
        ],
      ),
    );
  }
}

class _OrbitGuidePainter extends CustomPainter {
  final Color color;
  final Color accent;
  final double phase;

  _OrbitGuidePainter({
    required this.color,
    required this.accent,
    required this.phase,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final rx = size.shortestSide * 0.42;
    final ry = size.shortestSide * 0.18;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = color;

    canvas.drawOval(
      Rect.fromCenter(center: c, width: rx * 2, height: ry * 2),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: c, width: rx * 1.35, height: ry * 1.35),
      paint..color = accent.withValues(alpha: 0.25),
    );

    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = accent;
    canvas.drawArc(
      Rect.fromCenter(center: c, width: rx * 2, height: ry * 2),
      phase,
      0.9,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(covariant _OrbitGuidePainter oldDelegate) =>
      oldDelegate.phase != phase;
}

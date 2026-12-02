import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';

class MagneticButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool filled;

  const MagneticButton({
    super.key,
    required this.label,
    required this.onTap,
    this.filled = true,
  });

  @override
  State<MagneticButton> createState() => _MagneticButtonState();
}

class _MagneticButtonState extends State<MagneticButton> {
  bool _hovered = false;
  Offset _offset = Offset.zero;

  /// Magnetic pull is desktop-native only — expensive and unnecessary on web.
  bool get _magnetic =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux);

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final child = AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(_offset.dx, _offset.dy, 0),
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      decoration: BoxDecoration(
        color: widget.filled
            ? (_hovered ? AppColors.accentHover : AppColors.accent)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        border: widget.filled
            ? null
            : Border.all(color: AppColors.line(brightness)),
      ),
      child: Text(
        widget.label,
        style: AppTypography.title(
          widget.filled ? Colors.white : AppColors.text(brightness),
          size: 14,
        ),
      ),
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _offset = Offset.zero;
      }),
      onHover: _magnetic
          ? (e) {
              final box = context.findRenderObject() as RenderBox?;
              if (box == null) return;
              final center = Offset(box.size.width / 2, box.size.height / 2);
              final delta = e.localPosition - center;
              setState(() {
                _offset = Offset(delta.dx * 0.18, delta.dy * 0.18);
              });
            }
          : null,
      child: GestureDetector(onTap: widget.onTap, child: child),
    );
  }
}

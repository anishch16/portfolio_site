import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';

class CursorController extends ChangeNotifier {
  Offset position = Offset.zero;
  String? label;
  bool visible = false;

  /// Position updates must NOT notify — that rebuilt the whole app every move.
  void updatePosition(Offset pos) {
    position = pos;
    visible = true;
  }

  void setLabel(String? value) {
    if (label == value) return;
    label = value;
    notifyListeners();
  }

  void hide() {
    if (!visible && label == null) return;
    visible = false;
    label = null;
    notifyListeners();
  }
}

class CustomCursorScope extends InheritedNotifier<CursorController> {
  const CustomCursorScope({
    super.key,
    required CursorController controller,
    required super.child,
  }) : super(notifier: controller);

  static CursorController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CustomCursorScope>()?.notifier;

  static CursorController of(BuildContext context) {
    final c = maybeOf(context);
    assert(c != null, 'CustomCursorScope not found');
    return c!;
  }
}

bool get supportsCustomCursor {
  if (kIsWeb) return true;
  return defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.linux;
}

class CustomCursorOverlay extends StatefulWidget {
  final CursorController controller;

  const CustomCursorOverlay({super.key, required this.controller});

  @override
  State<CustomCursorOverlay> createState() => _CustomCursorOverlayState();
}

class _CustomCursorOverlayState extends State<CustomCursorOverlay>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  Offset _render = Offset.zero;
  bool _wasVisible = false;
  String? _lastLabel;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((_) {
      final target = widget.controller.position;
      final next = Offset.lerp(_render, target, 0.22)!;
      final moved = (next - _render).distance > 0.35;
      final visibilityChanged = widget.controller.visible != _wasVisible;
      final labelChanged = widget.controller.label != _lastLabel;
      if (moved || visibilityChanged || labelChanged) {
        _render = next;
        _wasVisible = widget.controller.visible;
        _lastLabel = widget.controller.label;
        setState(() {});
      }
    })
      ..start();
    widget.controller.addListener(_onController);
  }

  void _onController() => setState(() {});

  @override
  void dispose() {
    widget.controller.removeListener(_onController);
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.controller.visible) return const SizedBox.shrink();

    final label = widget.controller.label;
    final expanded = label != null && label.isNotEmpty;

    return IgnorePointer(
      child: RepaintBoundary(
        child: Stack(
          children: [
            Positioned(
              left: _render.dx - (expanded ? 48 : 8),
              top: _render.dy - (expanded ? 18 : 8),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                padding: expanded
                    ? const EdgeInsets.symmetric(horizontal: 14, vertical: 8)
                    : EdgeInsets.zero,
                width: expanded ? null : 16,
                height: expanded ? null : 16,
                decoration: BoxDecoration(
                  color: expanded ? AppColors.accent : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: expanded
                        ? AppColors.accent
                        : AppColors.accent.withValues(alpha: 0.85),
                    width: expanded ? 0 : 1.5,
                  ),
                  boxShadow: expanded
                      ? [
                          BoxShadow(
                            color: AppColors.accent.withValues(alpha: 0.35),
                            blurRadius: 18,
                          ),
                        ]
                      : null,
                ),
                child: expanded
                    ? Text(
                        label,
                        style: AppTypography.mono(Colors.white, size: 10),
                      )
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CursorHotspot extends StatelessWidget {
  final String label;
  final Widget child;

  const CursorHotspot({
    super.key,
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final cursor = CustomCursorScope.maybeOf(context);
    if (cursor == null || !supportsCustomCursor) return child;

    return MouseRegion(
      onEnter: (_) => cursor.setLabel(label),
      onExit: (_) => cursor.setLabel(null),
      child: child,
    );
  }
}

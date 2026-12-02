import 'package:flutter/material.dart';

/// Notifies [onVisibility] when the child enters/leaves the viewport.
/// Used to pause expensive animations off-screen.
class VisibilityPause extends StatefulWidget {
  final Widget child;
  final ValueChanged<bool> onVisibility;
  final double visibleFraction;

  const VisibilityPause({
    super.key,
    required this.child,
    required this.onVisibility,
    this.visibleFraction = 0.05,
  });

  @override
  State<VisibilityPause> createState() => _VisibilityPauseState();
}

class _VisibilityPauseState extends State<VisibilityPause> {
  ScrollPosition? _position;
  bool _visible = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _attach());
  }

  void _attach() {
    if (!mounted) return;
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_check);
    _check();
  }

  void _check() {
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;

    final views = WidgetsBinding.instance.platformDispatcher.views;
    if (views.isEmpty) return;
    final viewHeight =
        views.first.physicalSize.height / views.first.devicePixelRatio;

    final top = box.localToGlobal(Offset.zero).dy;
    final bottom = top + box.size.height;
    final visibleHeight =
        (bottom.clamp(0.0, viewHeight) - top.clamp(0.0, viewHeight))
            .clamp(0.0, box.size.height);
    final next = box.size.height <= 0
        ? false
        : (visibleHeight / box.size.height) >= widget.visibleFraction;

    if (next != _visible) {
      _visible = next;
      widget.onVisibility(next);
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

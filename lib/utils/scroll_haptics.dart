import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Throttled scroll feedback: real haptics on supported platforms,
/// no-op-safe on web (browser usually ignores HapticFeedback).
class ScrollHaptics {
  ScrollHaptics();

  double _lastTickOffset = 0;
  DateTime _lastFire = DateTime.fromMillisecondsSinceEpoch(0);
  static const _spacing = 140.0;
  static const _minInterval = Duration(milliseconds: 90);

  bool onScroll(ScrollNotification notification) {
    if (notification is! ScrollUpdateNotification) return false;
    final metrics = notification.metrics;
    if (metrics.axis != Axis.vertical) return false;

    final now = DateTime.now();
    if (now.difference(_lastFire) < _minInterval) return false;

    final pixels = metrics.pixels;
    if ((pixels - _lastTickOffset).abs() < _spacing) return false;

    _lastTickOffset = pixels;
    _lastFire = now;
    _pulse();
    return false;
  }

  void _pulse() {
    // Web: typically no device haptics; call is harmless.
    // Mobile / some desktop: light selection tick.
    if (kIsWeb) {
      // Soft visual-adjacent cue — selectionClick is ignored on most browsers.
      HapticFeedback.selectionClick();
      return;
    }
    HapticFeedback.selectionClick();
  }
}

/// Slightly heavier scroll feel for a tactile “weight”.
class TactileScrollPhysics extends ClampingScrollPhysics {
  const TactileScrollPhysics({super.parent});

  @override
  TactileScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return TactileScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  SpringDescription get spring => const SpringDescription(
        mass: 0.9,
        stiffness: 120,
        damping: 18,
      );
}

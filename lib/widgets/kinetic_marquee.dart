import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';
import 'package:portfolio_site/widgets/visibility_pause.dart';

class KineticMarquee extends StatefulWidget {
  final List<String> items;
  final double baseSpeed;
  final bool paused;

  const KineticMarquee({
    super.key,
    required this.items,
    this.baseSpeed = 0.35,
    this.paused = false,
  });

  @override
  State<KineticMarquee> createState() => _KineticMarqueeState();
}

class _KineticMarqueeState extends State<KineticMarquee>
    with SingleTickerProviderStateMixin {
  final ScrollController _controller = ScrollController();
  late final Ticker _ticker;
  double _offset = 0;
  int _frame = 0;
  bool _inView = true;

  bool get _shouldRun {
    final reduce = WidgetsBinding
        .instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    return !reduce && !widget.paused && _inView;
  }

  void _sync() {
    if (_shouldRun) {
      if (!_ticker.isActive) _ticker.start();
    } else if (_ticker.isActive) {
      _ticker.stop();
    }
  }

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((_) {
      if (!_shouldRun) return;
      _frame++;
      if (_frame % 3 != 0) return;
      if (!_controller.hasClients) return;
      final max = _controller.position.maxScrollExtent;
      if (max <= 0) return;
      _offset += widget.baseSpeed;
      if (_offset >= max / 2) _offset = 0;
      _controller.jumpTo(_offset);
    });
    if (_shouldRun) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _ticker.start();
      });
    }
  }

  @override
  void didUpdateWidget(covariant KineticMarquee oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final color = AppColors.muted(brightness);

    final children = <Widget>[
      for (var pass = 0; pass < 2; pass++)
        for (final item in widget.items) ...[
          Text(
            item.toUpperCase(),
            style: AppTypography.mono(color, size: 12),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              '/',
              style: AppTypography.mono(
                AppColors.accent.withValues(alpha: 0.8),
                size: 12,
              ),
            ),
          ),
        ],
    ];

    return VisibilityPause(
      onVisibility: (visible) {
        _inView = visible;
        _sync();
      },
      child: RepaintBoundary(
        child: Container(
          height: 52,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.line(brightness)),
              bottom: BorderSide(color: AppColors.line(brightness)),
            ),
          ),
          child: IgnorePointer(
            child: ListView(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

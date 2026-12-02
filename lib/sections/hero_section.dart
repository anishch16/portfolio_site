import 'package:flutter/material.dart';
import 'package:portfolio_site/core/constants/app_spacing.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';
import 'package:portfolio_site/data/portfolio_data.dart';
import 'package:portfolio_site/widgets/hero_tech_orbit.dart';
import 'package:portfolio_site/widgets/magnetic_button.dart';
import 'package:portfolio_site/widgets/masked_text_reveal.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onWorkTap;
  final VoidCallback onContactTap;
  final ValueNotifier<bool> pauseAnimations;

  const HeroSection({
    super.key,
    required this.onWorkTap,
    required this.onContactTap,
    required this.pauseAnimations,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final mobile = AppSpacing.isMobile(width);
    final pad = AppSpacing.pagePadding(width);
    final brightness = Theme.of(context).brightness;
    final displaySize = mobile ? 48.0 : (width < 1100 ? 58.0 : 76.0);

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MaskedTextReveal(
          delay: const Duration(milliseconds: 80),
          child: Text(
            '01  /  INTRO',
            style: AppTypography.mono(AppColors.muted(brightness), size: 12),
          ),
        ),
        SizedBox(height: mobile ? 28 : 36),
        MaskedTextReveal(
          delay: const Duration(milliseconds: 160),
          child: Text(
            PortfolioData.name,
            style: AppTypography.display(
              AppColors.text(brightness),
              size: displaySize,
            ),
          ),
        ),
        const SizedBox(height: 10),
        MaskedTextReveal(
          delay: const Duration(milliseconds: 260),
          child: Text(
            'Mobile Engineer',
            style: AppTypography.display(
              AppColors.accent,
              size: displaySize * 0.72,
            ),
          ),
        ),
        SizedBox(height: mobile ? 24 : 28),
        MaskedTextReveal(
          delay: const Duration(milliseconds: 360),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              PortfolioData.manifesto,
              style: AppTypography.body(
                AppColors.muted(brightness),
                size: mobile ? 15 : 17,
              ),
            ),
          ),
        ),
        SizedBox(height: mobile ? 28 : 36),
        SelectionContainer.disabled(
          child: MaskedTextReveal(
            delay: const Duration(milliseconds: 460),
            child: Wrap(
              spacing: 14,
              runSpacing: 12,
              children: [
                MagneticButton(
                  label: 'View selected works',
                  onTap: onWorkTap,
                ),
                MagneticButton(
                  label: 'Start a project',
                  filled: false,
                  onTap: onContactTap,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: mobile ? 40 : 56),
        const _ScrollMouseHint(),
      ],
    );

    final orbit = ValueListenableBuilder<bool>(
      valueListenable: pauseAnimations,
      builder: (context, scrolling, _) {
        return HeroTechOrbit(paused: scrolling);
      },
    );

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding:
            EdgeInsets.fromLTRB(pad, mobile ? 40 : 64, pad, mobile ? 48 : 72),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSpacing.maxContent),
            child: mobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      copy,
                      const SizedBox(height: 36),
                      MaskedTextReveal(
                        delay: const Duration(milliseconds: 500),
                        child: orbit,
                      ),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 6, child: copy),
                      const SizedBox(width: 32),
                      Expanded(
                        flex: 5,
                        child: MaskedTextReveal(
                          delay: const Duration(milliseconds: 420),
                          child: orbit,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _ScrollMouseHint extends StatefulWidget {
  const _ScrollMouseHint();

  @override
  State<_ScrollMouseHint> createState() => _ScrollMouseHintState();
}

class _ScrollMouseHintState extends State<_ScrollMouseHint>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    final reduce = WidgetsBinding
        .instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    if (!reduce) _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final border = AppColors.muted(brightness).withValues(alpha: 0.55);

    return Row(
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return SizedBox(
              width: 22,
              height: 34,
              child: CustomPaint(
                painter: _MousePainter(
                  border: border,
                  wheelColor: AppColors.accent,
                  wheelOffset: _controller.value * 8,
                ),
              ),
            );
          },
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SCROLL',
              style: AppTypography.mono(AppColors.muted(brightness), size: 10),
            ),
            const SizedBox(height: 4),
            Text(
              'Explore the work',
              style: AppTypography.body(
                AppColors.muted(brightness).withValues(alpha: 0.8),
                size: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MousePainter extends CustomPainter {
  final Color border;
  final Color wheelColor;
  final double wheelOffset;

  _MousePainter({
    required this.border,
    required this.wheelColor,
    required this.wheelOffset,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(1, 1, size.width - 2, size.height - 2),
      const Radius.circular(11),
    );
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = border;
    canvas.drawRRect(body, stroke);

    final wheelTop = 7.0 + wheelOffset.clamp(0, 10);
    final wheel = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width / 2, wheelTop),
        width: 3,
        height: 7,
      ),
      const Radius.circular(2),
    );
    canvas.drawRRect(wheel, Paint()..color = wheelColor);
  }

  @override
  bool shouldRepaint(covariant _MousePainter oldDelegate) =>
      oldDelegate.wheelOffset != wheelOffset ||
      oldDelegate.border != border ||
      oldDelegate.wheelColor != wheelColor;
}

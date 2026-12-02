import 'package:flutter/material.dart';
import 'package:portfolio_site/core/constants/app_spacing.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';
import 'package:portfolio_site/data/portfolio_data.dart';
import 'package:portfolio_site/widgets/masked_text_reveal.dart';

class EditorialAboutSection extends StatelessWidget {
  final Key sectionKey;

  const EditorialAboutSection({super.key, required this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final mobile = AppSpacing.isMobile(width);
    final pad = AppSpacing.pagePadding(width);
    final brightness = Theme.of(context).brightness;

    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '03  /  ABOUT',
          style: AppTypography.mono(AppColors.muted(brightness), size: 12),
        ),
        const SizedBox(height: 20),
        Text(
          'Discipline',
          style: AppTypography.headline(
            AppColors.text(brightness),
            size: mobile ? 36 : 48,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Flutter · Architecture · Shipping',
          style: AppTypography.mono(AppColors.accent, size: 12),
        ),
      ],
    );

    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          PortfolioData.aboutBio,
          style: AppTypography.body(
            AppColors.muted(brightness),
            size: mobile ? 15 : 16,
          ),
        ),
        const SizedBox(height: 36),
        Text(
          'CAPABILITIES',
          style: AppTypography.mono(AppColors.muted(brightness), size: 11),
        ),
        const SizedBox(height: 12),
        ...PortfolioData.capabilities.map(
          (cap) => _CapabilityRow(title: cap.title, body: cap.description),
        ),
      ],
    );

    return Container(
      key: sectionKey,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(pad, AppSpacing.section, pad, AppSpacing.xl),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContent),
          child: ScrollReveal(
            child: mobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      left,
                      const SizedBox(height: 28),
                      right,
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 4, child: left),
                      const SizedBox(width: 48),
                      Expanded(flex: 7, child: right),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _CapabilityRow extends StatefulWidget {
  final String title;
  final String body;

  const _CapabilityRow({required this.title, required this.body});

  @override
  State<_CapabilityRow> createState() => _CapabilityRowState();
}

class _CapabilityRowState extends State<_CapabilityRow>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _open = !_open);
    if (_open) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return Column(
      children: [
        InkWell(
          onTap: _toggle,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.line(brightness)),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: AppTypography.title(
                      AppColors.text(brightness),
                      size: 16,
                    ),
                  ),
                ),
                RotationTransition(
                  turns: Tween(begin: 0.0, end: 0.125).animate(_controller),
                  child: Icon(
                    Icons.add,
                    size: 18,
                    color: AppColors.muted(brightness),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizeTransition(
          sizeFactor: CurvedAnimation(
            parent: _controller,
            curve: Curves.easeOutCubic,
          ),
          axisAlignment: -1,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 18, top: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.body,
                style: AppTypography.body(
                  AppColors.muted(brightness),
                  size: 14,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

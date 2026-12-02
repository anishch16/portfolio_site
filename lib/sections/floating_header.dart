import 'dart:async';

import 'package:flutter/material.dart';
import 'package:portfolio_site/core/constants/app_spacing.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';
import 'package:portfolio_site/data/portfolio_data.dart';

class FloatingHeader extends StatefulWidget {
  final VoidCallback onWork;
  final VoidCallback onAbout;
  final VoidCallback onEducation;
  final VoidCallback onContact;
  final VoidCallback onToggleTheme;
  final bool isDark;
  final bool scrolled;

  const FloatingHeader({
    super.key,
    required this.onWork,
    required this.onAbout,
    required this.onEducation,
    required this.onContact,
    required this.onToggleTheme,
    required this.isDark,
    required this.scrolled,
  });

  @override
  State<FloatingHeader> createState() => _FloatingHeaderState();
}

class _FloatingHeaderState extends State<FloatingHeader> {
  late String _clock;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _clock = _format(DateTime.now());
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (!mounted) return;
      setState(() => _clock = _format(DateTime.now()));
    });
  }

  String _format(DateTime dt) {
    final isAm = dt.hour < 12;
    var h = dt.hour % 12;
    if (h == 0) h = 12;
    final m = dt.minute.toString().padLeft(2, '0');
    final period = isAm ? 'AM' : 'PM';
    return '${h.toString().padLeft(2, '0')}:$m $period';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final mobile = AppSpacing.isMobile(width);
    final pad = AppSpacing.pagePadding(width);
    final brightness = Theme.of(context).brightness;
    final bg = AppColors.bg(brightness).withValues(alpha: widget.scrolled ? 0.92 : 0.72);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      height: 72,
      padding: EdgeInsets.symmetric(horizontal: pad),
      decoration: BoxDecoration(
        color: bg,
        border: Border(
          bottom: BorderSide(
            color: AppColors.line(brightness)
                .withValues(alpha: widget.scrolled ? 1 : 0.4),
          ),
        ),
      ),
      child: Row(
        children: [
          Text(
            PortfolioData.monogram,
            style: AppTypography.title(AppColors.text(brightness), size: 18),
          ),
          if (!mobile) ...[
            const SizedBox(width: 24),
            Text(
              'KATHMANDU — $_clock',
              style: AppTypography.mono(AppColors.muted(brightness), size: 11),
            ),
          ],
          const Spacer(),
          if (!mobile) ...[
            _NavItem(label: 'Work', onTap: widget.onWork),
            _NavItem(label: 'About', onTap: widget.onAbout),
            _NavItem(label: 'Education', onTap: widget.onEducation),
            _NavItem(label: 'Contact', onTap: widget.onContact),
            const SizedBox(width: 12),
          ],
          IconButton(
            onPressed: widget.onToggleTheme,
            tooltip: widget.isDark ? 'Light mode' : 'Dark mode',
            icon: Icon(
              widget.isDark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
              color: AppColors.text(brightness),
              size: 20,
            ),
          ),
          if (mobile)
            PopupMenuButton<String>(
              icon: Icon(Icons.menu, color: AppColors.text(brightness)),
              color: AppColors.surface(brightness),
              onSelected: (v) {
                switch (v) {
                  case 'work':
                    widget.onWork();
                  case 'about':
                    widget.onAbout();
                  case 'education':
                    widget.onEducation();
                  case 'contact':
                    widget.onContact();
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'work', child: Text('Work')),
                PopupMenuItem(value: 'about', child: Text('About')),
                PopupMenuItem(value: 'education', child: Text('Education')),
                PopupMenuItem(value: 'contact', child: Text('Contact')),
              ],
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _NavItem({required this.label, required this.onTap});

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 160),
            style: AppTypography.title(
              _hovered ? AppColors.accent : AppColors.text(brightness),
              size: 14,
            ),
            child: Text(widget.label),
          ),
        ),
      ),
    );
  }
}

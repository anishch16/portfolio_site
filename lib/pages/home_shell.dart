import 'package:flutter/material.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/data/portfolio_data.dart';
import 'package:portfolio_site/sections/contact_footer_section.dart';
import 'package:portfolio_site/sections/editorial_about_section.dart';
import 'package:portfolio_site/sections/education_section.dart';
import 'package:portfolio_site/sections/floating_header.dart';
import 'package:portfolio_site/sections/hero_section.dart';
import 'package:portfolio_site/sections/selected_works_section.dart';
import 'package:portfolio_site/widgets/animated_grain_overlay.dart';
import 'package:portfolio_site/widgets/kinetic_marquee.dart';

class HomeShell extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  const HomeShell({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final _scrollController = ScrollController();
  final _scrollActive = ValueNotifier<bool>(false);
  final _workKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _educationKey = GlobalKey();
  final _contactKey = GlobalKey();
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final next = _scrollController.offset > 24;
      if (next != _scrolled) setState(() => _scrolled = next);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollActive.dispose();
    super.dispose();
  }

  Future<void> _scrollTo(GlobalKey key) async {
    final ctx = key.currentContext;
    if (ctx == null) return;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 780),
      curve: Curves.easeInOutCubic,
    );
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification is ScrollStartNotification) {
      _scrollActive.value = true;
    } else if (notification is ScrollEndNotification) {
      _scrollActive.value = false;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: AppColors.bg(Theme.of(context).brightness),
      body: Stack(
        children: [
          SelectionArea(
            child: NotificationListener<ScrollNotification>(
              onNotification: _onScrollNotification,
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const ClampingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 72),
                    HeroSection(
                      pauseAnimations: _scrollActive,
                      onWorkTap: () => _scrollTo(_workKey),
                      onContactTap: () => _scrollTo(_contactKey),
                    ),
                    ValueListenableBuilder<bool>(
                      valueListenable: _scrollActive,
                      builder: (context, scrolling, _) {
                        return KineticMarquee(
                          items: PortfolioData.marqueeItems,
                          paused: scrolling,
                        );
                      },
                    ),
                    SelectedWorksSection(sectionKey: _workKey),
                    EditorialAboutSection(sectionKey: _aboutKey),
                    EducationSection(sectionKey: _educationKey),
                    ContactFooterSection(sectionKey: _contactKey),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SelectionContainer.disabled(
              child: FloatingHeader(
                scrolled: _scrolled,
                isDark: isDark,
                onToggleTheme: widget.onToggleTheme,
                onWork: () => _scrollTo(_workKey),
                onAbout: () => _scrollTo(_aboutKey),
                onEducation: () => _scrollTo(_educationKey),
                onContact: () => _scrollTo(_contactKey),
              ),
            ),
          ),
          const Positioned.fill(child: AnimatedGrainOverlay()),
        ],
      ),
    );
  }
}

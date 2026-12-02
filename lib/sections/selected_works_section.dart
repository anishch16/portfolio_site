import 'package:flutter/material.dart';
import 'package:portfolio_site/core/constants/app_spacing.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';
import 'package:portfolio_site/data/models/project_model.dart';
import 'package:portfolio_site/data/portfolio_data.dart';
import 'package:portfolio_site/utils/url_utils.dart';
import 'package:portfolio_site/widgets/magnetic_button.dart';
import 'package:portfolio_site/widgets/masked_text_reveal.dart';

class SelectedWorksSection extends StatefulWidget {
  final Key sectionKey;

  const SelectedWorksSection({super.key, required this.sectionKey});

  @override
  State<SelectedWorksSection> createState() => _SelectedWorksSectionState();
}

class _SelectedWorksSectionState extends State<SelectedWorksSection> {
  int? _hoveredIndex;

  void _openDetail(ProjectModel project) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Close',
      barrierColor: Colors.black.withValues(alpha: 0.55),
      transitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (context, anim, secondary) {
        return Align(
          alignment: Alignment.centerRight,
          child: _CaseStudyDrawer(project: project),
        );
      },
      transitionBuilder: (context, anim, secondary, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: FadeTransition(opacity: anim, child: child),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final mobile = AppSpacing.isMobile(width);
    final pad = AppSpacing.pagePadding(width);
    final brightness = Theme.of(context).brightness;
    const groups = PortfolioData.workGroups;
    final flatProjects = [
      for (final g in groups) ...g.projects,
    ];

    final projectWidgets = <Widget>[];
    var globalIndex = 0;
    for (final group in groups) {
      projectWidgets.add(_CompanyHeader(group: group));
      for (final project in group.projects) {
        final index = globalIndex++;
        projectWidgets.add(
          _ProjectRow(
            index: index,
            project: project,
            dimmed: _hoveredIndex != null && _hoveredIndex != index,
            onHover: (hovering) {
              setState(() => _hoveredIndex = hovering ? index : null);
            },
            onTap: () => _openDetail(project),
          ),
        );
      }
      projectWidgets.add(const SizedBox(height: 28));
    }

    return Container(
      key: widget.sectionKey,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(pad, AppSpacing.section, pad, AppSpacing.xl),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContent),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScrollReveal(
                child: Row(
                  children: [
                    Text(
                      '02  /  SELECTED WORKS',
                      style: AppTypography.mono(
                        AppColors.muted(brightness),
                        size: 12,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${flatProjects.length.toString().padLeft(2, '0')} PROJECTS',
                      style: AppTypography.mono(
                        AppColors.muted(brightness),
                        size: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              ScrollReveal(
                delay: const Duration(milliseconds: 80),
                child: Text(
                  'Case studies from production Flutter apps.',
                  style: AppTypography.headline(
                    AppColors.text(brightness),
                    size: mobile ? 32 : 44,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ...projectWidgets,
            ],
          ),
        ),
      ),
    );
  }
}

class _CompanyHeader extends StatelessWidget {
  final WorkCompanyGroup group;

  const _CompanyHeader({required this.group});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final mobile = AppSpacing.isMobile(MediaQuery.sizeOf(context).width);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => openExternalUrl(group.website),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  group.company.toUpperCase(),
                  style: AppTypography.mono(AppColors.accent, size: 12),
                ),
                const SizedBox(height: 8),
                Text(
                  group.role,
                  style: AppTypography.headline(
                    AppColors.text(brightness),
                    size: mobile ? 26 : 32,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  group.dateRange,
                  style: AppTypography.mono(
                    AppColors.muted(brightness),
                    size: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: mobile ? 560 : 720),
            child: Text(
              group.summary,
              style: AppTypography.body(
                AppColors.muted(brightness),
                size: mobile ? 14 : 15,
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ProjectRow extends StatelessWidget {
  final int index;
  final ProjectModel project;
  final bool dimmed;
  final ValueChanged<bool> onHover;
  final VoidCallback onTap;

  const _ProjectRow({
    required this.index,
    required this.project,
    required this.dimmed,
    required this.onHover,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final mobile = AppSpacing.isMobile(MediaQuery.sizeOf(context).width);
    final indexLabel = (index + 1).toString().padLeft(2, '0');

    return MouseRegion(
      onEnter: (_) => onHover(true),
      onExit: (_) => onHover(false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 180),
          opacity: dimmed ? 0.4 : 1,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: mobile ? 22 : 28),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.line(brightness)),
              ),
            ),
            child: mobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        indexLabel,
                        style: AppTypography.mono(
                          AppColors.accent,
                          size: 12,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        project.title,
                        style: AppTypography.headline(
                          AppColors.text(brightness),
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${project.role}  ·  ${project.year}',
                        style: AppTypography.body(
                          AppColors.muted(brightness),
                          size: 13,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: project.tags
                            .map(
                              (t) => Text(
                                t.toUpperCase(),
                                style: AppTypography.mono(
                                  AppColors.muted(brightness),
                                  size: 10,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      SizedBox(
                        width: 56,
                        child: Text(
                          indexLabel,
                          style: AppTypography.mono(
                            AppColors.accent,
                            size: 13,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Text(
                          project.title,
                          style: AppTypography.headline(
                            AppColors.text(brightness),
                            size: 34,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          project.role,
                          style: AppTypography.body(
                            AppColors.muted(brightness),
                            size: 14,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Wrap(
                          spacing: 10,
                          children: project.tags
                              .take(3)
                              .map(
                                (t) => Text(
                                  t.toUpperCase(),
                                  style: AppTypography.mono(
                                    AppColors.muted(brightness),
                                    size: 10,
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      SizedBox(
                        width: 64,
                        child: Text(
                          project.year,
                          textAlign: TextAlign.right,
                          style: AppTypography.mono(
                            AppColors.muted(brightness),
                            size: 12,
                          ),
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

class _CaseStudyDrawer extends StatelessWidget {
  final ProjectModel project;

  const _CaseStudyDrawer({required this.project});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final panelWidth = width < 720 ? width : 480.0;
    final brightness = Theme.of(context).brightness;

    return Material(
      color: AppColors.surface(brightness),
      child: SizedBox(
        width: panelWidth,
        height: double.infinity,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 20, 28, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        project.title,
                        style: AppTypography.headline(
                          AppColors.text(brightness),
                          size: 32,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.close,
                        color: AppColors.text(brightness),
                      ),
                    ),
                  ],
                ),
                Text(
                  '${project.category} · ${project.company} · ${project.year}',
                  style: AppTypography.mono(
                    AppColors.muted(brightness),
                    size: 11,
                  ),
                ),
                if (project.metric != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    project.metric!,
                    style: AppTypography.title(AppColors.accent, size: 16),
                  ),
                ],
                const SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: AspectRatio(
                    aspectRatio: 16 / 10,
                    child: Image.asset(
                      project.imagePath,
                      fit: BoxFit.cover,
                      cacheWidth: 900,
                      errorBuilder: (_, __, ___) =>
                          ColoredBox(color: AppColors.surface(brightness)),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project.summary,
                          style: AppTypography.body(
                            AppColors.muted(brightness),
                            size: 15,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'PROBLEM',
                          style: AppTypography.mono(AppColors.accent, size: 11),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          project.problem,
                          style: AppTypography.body(
                            AppColors.muted(brightness),
                            size: 14,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'SOLUTION',
                          style: AppTypography.mono(AppColors.accent, size: 11),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          project.solution,
                          style: AppTypography.body(
                            AppColors.muted(brightness),
                            size: 14,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          children: project.tags
                              .map(
                                (t) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.line(brightness),
                                    ),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    t,
                                    style: AppTypography.mono(
                                      AppColors.muted(brightness),
                                      size: 10,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ),
                if (project.playStoreUrl != null) ...[
                  const SizedBox(height: 16),
                  SelectionContainer.disabled(
                    child: MagneticButton(
                      label: 'Open Play Store',
                      onTap: () => openExternalUrl(project.playStoreUrl!),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

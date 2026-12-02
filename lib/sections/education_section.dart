import 'package:flutter/material.dart';
import 'package:portfolio_site/core/constants/app_spacing.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';
import 'package:portfolio_site/data/portfolio_data.dart';
import 'package:portfolio_site/widgets/masked_text_reveal.dart';

class EducationSection extends StatelessWidget {
  final Key sectionKey;

  const EducationSection({super.key, required this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final mobile = AppSpacing.isMobile(width);
    final pad = AppSpacing.pagePadding(width);
    final brightness = Theme.of(context).brightness;
    const edu = PortfolioData.education;

    return Container(
      key: sectionKey,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(pad, AppSpacing.section, pad, AppSpacing.xl),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContent),
          child: ScrollReveal(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '04  /  EDUCATION',
                  style: AppTypography.mono(
                    AppColors.muted(brightness),
                    size: 12,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Foundation.',
                  style: AppTypography.headline(
                    AppColors.text(brightness),
                    size: mobile ? 28 : 36,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: AppColors.surface(brightness),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.line(brightness)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'BSc. CSIT',
                        style: AppTypography.headline(
                          AppColors.text(brightness),
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        edu.degree,
                        style: AppTypography.body(
                          AppColors.muted(brightness),
                          size: 14,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        edu.institution,
                        style: AppTypography.title(AppColors.accent, size: 15),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        edu.dateRange,
                        style: AppTypography.mono(
                          AppColors.muted(brightness),
                          size: 11,
                        ),
                      ),
                    ],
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

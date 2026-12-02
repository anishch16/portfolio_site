import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_site/core/constants/app_spacing.dart';
import 'package:portfolio_site/core/theme/app_colors.dart';
import 'package:portfolio_site/core/theme/app_typography.dart';
import 'package:portfolio_site/data/portfolio_data.dart';
import 'package:portfolio_site/utils/url_utils.dart';
import 'package:portfolio_site/widgets/magnetic_button.dart';
import 'package:portfolio_site/widgets/masked_text_reveal.dart';

class ContactFooterSection extends StatefulWidget {
  final Key sectionKey;

  const ContactFooterSection({super.key, required this.sectionKey});

  @override
  State<ContactFooterSection> createState() => _ContactFooterSectionState();
}

class _ContactFooterSectionState extends State<ContactFooterSection> {
  bool _copied = false;

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: PortfolioData.email));
    setState(() => _copied = true);
    await Future.delayed(const Duration(milliseconds: 1800));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final mobile = AppSpacing.isMobile(width);
    final pad = AppSpacing.pagePadding(width);
    final brightness = Theme.of(context).brightness;

    return Container(
      key: widget.sectionKey,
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
                  '05  /  CONTACT',
                  style: AppTypography.mono(
                    AppColors.muted(brightness),
                    size: 12,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  mobile ? "Let's\nbuild." : "Let's build something solid.",
                  style: AppTypography.display(
                    AppColors.text(brightness),
                    size: mobile ? 56 : 80,
                  ),
                ),
                const SizedBox(height: 18),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Text(
                    PortfolioData.contactLine,
                    style: AppTypography.body(
                      AppColors.muted(brightness),
                      size: 16,
                    ),
                  ),
                ),
                const SizedBox(height: 36),
                SelectionContainer.disabled(
                  child: Wrap(
                    spacing: 14,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      MagneticButton(
                        label: 'Copy email',
                        onTap: _copyEmail,
                      ),
                      MagneticButton(
                        label: 'Email me',
                        filled: false,
                        onTap: () => openEmail(
                          PortfolioData.email,
                          subject: 'Portfolio inquiry',
                        ),
                      ),
                      MagneticButton(
                        label: "Let's Talk",
                        filled: false,
                        onTap: () => openPhone(PortfolioData.phone),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  PortfolioData.email,
                  style: AppTypography.mono(
                    AppColors.accent,
                    size: 13,
                  ),
                ),
                const SizedBox(height: 48),
                Divider(color: AppColors.line(brightness), height: 1),
                const SizedBox(height: 24),
                Row(
                  children: [
                    for (final social in PortfolioData.socials) ...[
                      GestureDetector(
                        onTap: () => openExternalUrl(social.url),
                        child: Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: Text(
                            social.label.toUpperCase(),
                            style: AppTypography.mono(
                              AppColors.muted(brightness),
                              size: 11,
                            ),
                          ),
                        ),
                      ),
                    ],
                    const Spacer(),
                    Text(
                      '© ${DateTime.now().year} ${PortfolioData.monogram}',
                      style: AppTypography.mono(
                        AppColors.muted(brightness),
                        size: 11,
                      ),
                    ),
                  ],
                ),
                AnimatedSlide(
                  offset: _copied ? Offset.zero : const Offset(0, 1.2),
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutCubic,
                  child: AnimatedOpacity(
                    opacity: _copied ? 1 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Container(
                      margin: const EdgeInsets.only(top: 24),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Email copied',
                        style: AppTypography.mono(Colors.white, size: 11),
                      ),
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

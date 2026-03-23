// lib/presentation/widgets/footer/footer_widget.dart
//
// Site footer with brand, quick links, contact info, and copyright.

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/url_utils.dart';
import '../../viewmodels/portfolio_viewmodel.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key, required this.onSectionTap});

  final void Function(int index) onSectionTap;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PortfolioViewModel>();
    final theme = Theme.of(context);
    final isMobile = MediaQuery.of(context).size.width < 700;
    final year = DateTime.now().year;

    return Container(
      width: double.infinity,
      color: theme.colorScheme.surfaceVariant,
      padding: EdgeInsets.symmetric(
        vertical: 20,
        horizontal: isMobile ? 20 : 80,
      ),
      child: Column(
        children: [
          // ── Bottom Bar ──────────────────────────────────────────────────
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text(
                '© $year ${AppConstants.name}. All rights reserved.',
                style: theme.textTheme.bodySmall,
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Built with ', style: theme.textTheme.bodySmall),
                  const Icon(Icons.favorite_rounded,
                      size: 14, color: AppTheme.primary),
                  Text(' using Flutter', style: theme.textTheme.bodySmall),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Brand Column ───────────────────────────────────────────────────────────────
class _BrandColumn extends StatelessWidget {
  const _BrandColumn({required this.vm});

  final PortfolioViewModel vm;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: AppConstants.brandName,
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              TextSpan(
                text: AppConstants.brandSuffix,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Flutter Developer crafting production-grade mobile experiences with clean architecture.',
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 14),
        Row(
          children: vm.socialLinks.map((s) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: InkWell(
                onTap: () => UrlUtils.launch(context, s.url),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.background.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: theme.colorScheme.outline),
                  ),
                  child: s.icon is IconData
                      ? Icon(s.icon, size: 14)
                      : FaIcon(s.icon as IconData, size: 12),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// ── Quick Links Column ─────────────────────────────────────────────────────────
class _QuickLinksColumn extends StatelessWidget {
  const _QuickLinksColumn({required this.vm, required this.onSectionTap});

  final PortfolioViewModel vm;
  final void Function(int index) onSectionTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Show first 4 nav items as quick links
    final links = vm.navItems.take(4).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Links', style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        ...links.asMap().entries.map((e) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: TextButton(
              onPressed: () => onSectionTap(e.key),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                e.value,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

// ── Contact Column ─────────────────────────────────────────────────────────────
class _ContactColumn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Get in Touch', style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => UrlUtils.launchEmail(context, AppConstants.email),
          child: Text(
            AppConstants.email,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppTheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 6),
        InkWell(
          onTap: () => UrlUtils.launchPhone(context, AppConstants.phone),
          child: Text(
            AppConstants.phone,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppTheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(AppConstants.location, style: theme.textTheme.bodySmall),
      ],
    );
  }
}

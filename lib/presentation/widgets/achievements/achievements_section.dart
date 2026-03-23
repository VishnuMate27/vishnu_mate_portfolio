// lib/presentation/widgets/achievements/achievements_section.dart
//
// Achievement cards + Certifications sub-section.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../viewmodels/portfolio_viewmodel.dart';
import '../common/section_header.dart';

class AchievementsSection extends StatelessWidget {
  const AchievementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PortfolioViewModel>();
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isTablet = MediaQuery.of(context).size.width < 1024;

    return Container(
      width: double.infinity,
      color: Theme.of(context).colorScheme.background,
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 20 : 80,
      ),
      child: Column(
        children: [
          const SectionHeader(
            title: 'Achievements & Recognition',
            subtitle: 'Milestones that define my journey',
          ),

          // ── Achievement Cards Grid ─────────────────────────────────────
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 3),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: isMobile ? 2.2 : 1.5,
            ),
            itemCount: vm.achievements.length,
            itemBuilder: (context, i) {
              return _AchievementCard(achievement: vm.achievements[i])
                  .animate(delay: (i * 80).ms)
                  .fadeIn(duration: 500.ms)
                  .slideY(begin: 0.2, end: 0);
            },
          ),

          const SizedBox(height: 60),

          // ── Certifications ─────────────────────────────────────────────
          _CertificationsBlock(vm: vm),
        ],
      ),
    );
  }
}

// ── Achievement Card ───────────────────────────────────────────────────────────
class _AchievementCard extends StatefulWidget {
  const _AchievementCard({required this.achievement});

  final dynamic achievement;

  @override
  State<_AchievementCard> createState() => _AchievementCardState();
}

class _AchievementCardState extends State<_AchievementCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final a = widget.achievement;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        transform: Matrix4.identity()
          ..translate(0.0, _hovered ? -6.0 : 0.0),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _hovered ? AppTheme.primary : theme.colorScheme.outline,
            width: _hovered ? 1.5 : 1,
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 6),
                  )
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon + year row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _hovered
                        ? AppTheme.primary
                        : AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    a.icon,
                    size: 22,
                    color: _hovered ? Colors.white : AppTheme.primary,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: theme.colorScheme.outline),
                  ),
                  child: Text(a.year, style: theme.textTheme.bodySmall),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Title
            Text(
              a.title,
              style: theme.textTheme.titleMedium?.copyWith(
                color: _hovered ? AppTheme.primary : null,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 6),

            // Description
            Expanded(
              child: Text(
                a.description,
                style: theme.textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
                maxLines: 3,
              ),
            ),

            const SizedBox(height: 10),

            // Highlight badge
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color: AppTheme.primary.withOpacity(0.25)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star_rounded,
                      size: 12, color: AppTheme.primary),
                  const SizedBox(width: 4),
                  Text(
                    a.highlight,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Certifications Block ───────────────────────────────────────────────────────
class _CertificationsBlock extends StatelessWidget {
  const _CertificationsBlock({required this.vm});

  final PortfolioViewModel vm;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.outline),
      ),
      child: Column(
        children: [
          Text('Certifications', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text('Professional credentials and learning',
              style: theme.textTheme.bodyMedium),
          const SizedBox(height: 32),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: vm.certifications.asMap().entries.map((entry) {
              final cert = entry.value;
              final i = entry.key;
              return SizedBox(
                width: isMobile ? double.infinity : 250,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color:
                        theme.colorScheme.background.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: theme.colorScheme.outline),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.menu_book_rounded,
                          color: AppTheme.primary, size: 28),
                      const SizedBox(height: 10),
                      Text(cert.name,
                          style: theme.textTheme.titleMedium,
                          textAlign: TextAlign.center),
                      const SizedBox(height: 4),
                      Text(cert.organization,
                          style: theme.textTheme.bodySmall),
                      const SizedBox(height: 4),
                      Text(cert.year,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: AppTheme.primary)),
                    ],
                  ),
                )
                    .animate(delay: (i * 100).ms)
                    .fadeIn(duration: 400.ms)
                    .scale(begin: const Offset(0.9, 0.9)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

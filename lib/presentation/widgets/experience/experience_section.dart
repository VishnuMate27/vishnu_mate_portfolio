// lib/presentation/widgets/experience/experience_section.dart
//
// Work experience timeline with metric badges and highlight bullets.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/url_utils.dart';
import '../../viewmodels/portfolio_viewmodel.dart';
import '../common/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PortfolioViewModel>();
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Container(
      width: double.infinity,
      color: Theme.of(context).colorScheme.surface.withOpacity(0.5),
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 20 : 80,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              const SectionHeader(
                title: 'Experience',
                subtitle: 'Building production-grade solutions at scale',
              ),

              // Timeline
              ...vm.experiences.asMap().entries.map((entry) {
                final i = entry.key;
                final exp = entry.value;
                return _ExperienceCard(experience: exp, index: i)
                    .animate(delay: (i * 200).ms)
                    .fadeIn(duration: 600.ms)
                    .slideY(begin: 0.15, end: 0);
              }),

              const SizedBox(height: 40),

              // Download Resume CTA
              ElevatedButton.icon(
                onPressed: () => UrlUtils.launch(context, AppConstants.resumeUrl),
                icon: const Icon(Icons.download_rounded),
                label: const Text('Download Full Resume'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Experience Card with Timeline Dot ─────────────────────────────────────────
class _ExperienceCard extends StatelessWidget {
  const _ExperienceCard({required this.experience, required this.index});

  final dynamic experience;
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Timeline dot + line ──────────────────────────────────────
          if (!isMobile)
            SizedBox(
              width: 32,
              child: Column(
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    margin: const EdgeInsets.only(top: 24),
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: theme.colorScheme.background,
                        width: 3,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(width: 8),

          // ── Card ──────────────────────────────────────────────────────
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.colorScheme.outline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppTheme.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(Icons.work_rounded,
                                color: AppTheme.primary, size: 18),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(experience.title,
                                  style: theme.textTheme.titleLarge),
                              Text(experience.company,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: AppTheme.primary,
                                  )),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.calendar_today_rounded,
                                  size: 14,
                                  color: theme.colorScheme.onSurfaceVariant),
                              const SizedBox(width: 4),
                              Text(experience.period,
                                  style: theme.textTheme.bodySmall),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(experience.location,
                              style: theme.textTheme.bodySmall),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: AppTheme.primary.withOpacity(0.25)),
                            ),
                            child: Text(experience.type,
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: AppTheme.primary)),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ── Metrics Row ──────────────────────────────────────
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.background.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: theme.colorScheme.outline),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: (experience.metrics as Map<String, String>)
                          .entries
                          .map((e) => Column(
                                children: [
                                  Text(
                                    e.value,
                                    style: theme.textTheme.titleLarge?.copyWith(
                                      color: AppTheme.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(e.key,
                                      style: theme.textTheme.bodySmall),
                                ],
                              ))
                          .toList(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Highlights ───────────────────────────────────────
                  ...((experience.highlights as List<String>).map((h) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Icon(Icons.trending_up_rounded,
                                size: 16, color: AppTheme.primary),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(h, style: theme.textTheme.bodyMedium),
                          ),
                        ],
                      ),
                    );
                  })),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

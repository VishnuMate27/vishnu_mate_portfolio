// lib/presentation/widgets/about/about_section.dart
//
// "About Me" section with text on the left and a glassmorphic tech-stack card.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../viewmodels/portfolio_viewmodel.dart';
import '../common/section_header.dart';
import '../common/tech_chip.dart';
import '../common/stat_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PortfolioViewModel>();
    final isMobile = MediaQuery.of(context).size.width < 900;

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
            title: 'About Me',
            subtitle: 'Building the future, one app at a time',
          ),
          isMobile
              ? Column(
                  children: [
                    _AboutText().animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),
                    const SizedBox(height: 40),
                    _TechStackCard(vm: vm)
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .slideX(begin: 0.2, end: 0),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _AboutText()
                          .animate()
                          .fadeIn(duration: 600.ms)
                          .slideX(begin: -0.2, end: 0),
                    ),
                    const SizedBox(width: 60),
                    Expanded(
                      child: _TechStackCard(vm: vm)
                          .animate()
                          .fadeIn(duration: 600.ms)
                          .slideX(begin: 0.2, end: 0),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

// ── About Text Column ──────────────────────────────────────────────────────────
class _AboutText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: theme.textTheme.bodyLarge,
            children: const [
              TextSpan(text: "I'm a "),
              TextSpan(
                text: 'Flutter Developer',
                style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text: ' with 2+ years of experience building production-grade mobile applications. '
                    'I specialize in ',
              ),
              TextSpan(
                text: 'Clean Architecture',
                style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600),
              ),
              TextSpan(text: ' and '),
              TextSpan(
                text: 'BLoC pattern',
                style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600),
              ),
              TextSpan(text: ', delivering scalable and maintainable codebases.'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "My expertise spans the entire mobile development lifecycle—from architecting robust "
          "solutions to implementing complex features, integrating RESTful APIs, and optimizing "
          "app performance. I've worked with modern backend technologies like Firebase and "
          "Supabase, and have hands-on experience with native integrations using Swift, Java, and C++.",
          style: theme.textTheme.bodyLarge,
        ),
        const SizedBox(height: 16),
        Text(
          "I'm passionate about writing clean, testable code and building apps that not only work "
          "flawlessly but also provide an exceptional user experience.",
          style: theme.textTheme.bodyLarge,
        ),
        const SizedBox(height: 32),

        // ── Feature Highlights Grid ──────────────────────────────────────
        const Wrap(
          spacing: 20,
          runSpacing: 20,
          children: const [
            _FeatureTile(
              icon: Icons.phone_android_rounded,
              title: 'Mobile First',
              subtitle: 'Native performance',
            ),
            _FeatureTile(
              icon: Icons.code_rounded,
              title: 'Clean Code',
              subtitle: 'Maintainable & scalable',
            ),
            _FeatureTile(
              icon: Icons.storage_rounded,
              title: 'Backend Ready',
              subtitle: 'APIs & databases',
            ),
            _FeatureTile(
              icon: Icons.cloud_rounded,
              title: 'DevOps',
              subtitle: 'CI/CD pipelines',
            ),
          ],
        ),
      ],
    );
  }
}

// ── Feature Tile ───────────────────────────────────────────────────────────────
class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Tech Stack Card ────────────────────────────────────────────────────────────
class _TechStackCard extends StatelessWidget {
  const _TechStackCard({required this.vm});

  final PortfolioViewModel vm;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.colorScheme.outline),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withOpacity(0.08),
            blurRadius: 40,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.code_rounded, color: AppTheme.primary, size: 20),
              const SizedBox(width: 8),
              Text('Tech Stack', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 20),

          // Chip Grid
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: vm.techStack.map((t) => TechChip(label: t)).toList(),
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),

          // Stats Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: vm.aboutStats.map((s) {
              return StatCard(value: s.value, label: s.label, compact: true);
            }).toList(),
          ),
        ],
      ),
    );
  }
}

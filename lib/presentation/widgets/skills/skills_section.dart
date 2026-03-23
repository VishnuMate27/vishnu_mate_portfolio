// lib/presentation/widgets/skills/skills_section.dart
//
// Skills & Expertise section with category cards and summary stats.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../viewmodels/portfolio_viewmodel.dart';
import '../common/section_header.dart';
import '../common/tech_chip.dart';
import '../common/stat_card.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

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
            title: 'Skills & Expertise',
            subtitle: 'Technologies I work with daily',
          ),

          // ── Category Cards ─────────────────────────────────────────────
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 3),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: isMobile ? 1.8 : 1.4,
            ),
            itemCount: vm.skillCategories.length,
            itemBuilder: (context, i) {
              final cat = vm.skillCategories[i];
              return _SkillCategoryCard(category: cat)
                  .animate(delay: (i * 80).ms)
                  .fadeIn(duration: 500.ms)
                  .slideY(begin: 0.2, end: 0);
            },
          ),

          const SizedBox(height: 60),
        ],
      ),
    );
  }
}

// ── Skill Category Card ────────────────────────────────────────────────────────
class _SkillCategoryCard extends StatefulWidget {
  const _SkillCategoryCard({required this.category});

  final dynamic category; // SkillCategory

  @override
  State<_SkillCategoryCard> createState() => _SkillCategoryCardState();
}

class _SkillCategoryCardState extends State<_SkillCategoryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered ? AppTheme.primary : theme.colorScheme.outline,
            width: _hovered ? 1.5 : 1,
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _hovered
                        ? AppTheme.primary
                        : AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    widget.category.icon,
                    size: 18,
                    color: _hovered ? Colors.white : AppTheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.category.title,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Skill chips
            Expanded(
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: (widget.category.skills as List<String>)
                    .map((s) => TechChip(label: s))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// lib/presentation/widgets/projects/projects_section.dart
//
// Featured projects with image, tech chips, highlights and links.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/url_utils.dart';
import '../../viewmodels/portfolio_viewmodel.dart';
import '../common/section_header.dart';
import '../common/tech_chip.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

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
            title: 'Featured Projects',
            subtitle: 'Production-ready applications built with clean architecture',
          ),
          ...vm.projects.asMap().entries.map((entry) {
            final i = entry.key;
            final project = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 64),
              child: _ProjectCard(project: project, reverse: i % 2 == 1)
                  .animate(delay: (i * 200).ms)
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: 0.15, end: 0),
            );
          }),

          // "View All on GitHub" CTA
          OutlinedButton.icon(
            onPressed: () => UrlUtils.launch(context, AppConstants.githubUrl),
            icon: const FaIcon(FontAwesomeIcons.github, size: 18),
            label: const Text('View All Projects on GitHub'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Project Card ───────────────────────────────────────────────────────────────
class _ProjectCard extends StatefulWidget {
  const _ProjectCard({required this.project, required this.reverse});

  final dynamic project;
  final bool reverse;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _imageHovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    final imageWidget = _ProjectImage(
      project: widget.project,
      hovered: _imageHovered,
      onHoverChanged: (v) => setState(() => _imageHovered = v),
    );
    final detailWidget = _ProjectDetails(project: widget.project);

    if (isMobile) {
      return Column(
        children: [imageWidget, const SizedBox(height: 28), detailWidget],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.reverse
          ? [Expanded(child: detailWidget), const SizedBox(width: 48), Expanded(child: imageWidget)]
          : [Expanded(child: imageWidget), const SizedBox(width: 48), Expanded(child: detailWidget)],
    );
  }
}

// ── Project Image with hover overlay ──────────────────────────────────────────
class _ProjectImage extends StatelessWidget {
  const _ProjectImage({
    required this.project,
    required this.hovered,
    required this.onHoverChanged,
  });

  final dynamic project;
  final bool hovered;
  final ValueChanged<bool> onHoverChanged;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => onHoverChanged(true),
      onExit: (_) => onHoverChanged(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.identity()..scale(hovered ? 1.02 : 1.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Project image
              CachedNetworkImage(
                imageUrl: project.imageUrl,
                height: 320,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  height: 320,
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (_, __, ___) => Container(
                  height: 320,
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  child: Icon(Icons.image_not_supported_rounded,
                      color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
              ),

              // Gradient overlay
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Theme.of(context).colorScheme.background.withOpacity(0.5),
                      ],
                    ),
                  ),
                ),
              ),

              // Hover overlay with GitHub + Live buttons
              AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: hovered ? 1.0 : 0.0,
                child: Positioned.fill(
                  child: Container(
                    color: AppTheme.primary.withOpacity(0.9),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _OverlayButton(
                          icon: FontAwesomeIcons.github,
                          label: 'Code',
                          onTap: () => UrlUtils.launch(
                            context,
                            project.githubUrl,
                          ),
                        ),
                        const SizedBox(width: 16),
                        _OverlayButton(
                          icon: Icons.open_in_new_rounded,
                          label: 'Live',
                          onTap: () => UrlUtils.launch(
                            context,
                            project.liveUrl,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Hover Overlay Button ───────────────────────────────────────────────────────
class _OverlayButton extends StatelessWidget {
  const _OverlayButton({required this.icon, required this.label, required this.onTap});

  final dynamic icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.background,
          borderRadius: BorderRadius.circular(40),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon is IconData
                ? Icon(icon, size: 16)
                : FaIcon(icon, size: 14),
            const SizedBox(width: 8),
            Text(label, style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
      ),
    );
  }
}

// ── Project Details Panel ──────────────────────────────────────────────────────
class _ProjectDetails extends StatelessWidget {
  const _ProjectDetails({required this.project});

  final dynamic project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Architecture badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.primary.withOpacity(0.25)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.layers_rounded, size: 12, color: AppTheme.primary),
              const SizedBox(width: 6),
              Text(
                project.architecture,
                style: theme.textTheme.bodySmall?.copyWith(color: AppTheme.primary),
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // Project title
        Text(project.title, style: theme.textTheme.headlineMedium),
        const SizedBox(height: 10),

        // Description
        Text(project.description, style: theme.textTheme.bodyLarge),
        const SizedBox(height: 16),

        // Tech chips
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: (project.tech as List<String>).map((t) => TechChip(label: t)).toList(),
        ),

        const SizedBox(height: 16),

        // Highlights
        Wrap(
          spacing: 20,
          runSpacing: 8,
          children: (project.highlights as List<String>).map((h) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppTheme.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(h, style: theme.textTheme.bodyMedium),
              ],
            );
          }).toList(),
        ),

        const SizedBox(height: 24),

        // Action Buttons
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: () => UrlUtils.launch(context, project.githubUrl),
              icon: const FaIcon(FontAwesomeIcons.github, size: 14),
              label: const Text('View Code'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () => UrlUtils.launch(context, project.liveUrl),
              icon: const Icon(Icons.open_in_new_rounded, size: 14),
              label: const Text('Live Demo'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

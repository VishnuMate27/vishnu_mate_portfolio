// lib/presentation/widgets/common/section_header.dart
//
// Reusable section heading widget used by every portfolio section.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          title,
          style: theme.textTheme.displayMedium,
          textAlign: TextAlign.center,
        )
            .animate()
            .fadeIn(duration: 600.ms)
            .slideY(begin: 0.2, end: 0),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: theme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        )
            .animate(delay: 100.ms)
            .fadeIn(duration: 600.ms),
        const SizedBox(height: 56),
      ],
    );
  }
}

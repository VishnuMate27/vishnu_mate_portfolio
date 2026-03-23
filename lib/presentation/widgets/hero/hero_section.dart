// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:provider/provider.dart';
// import '../../../core/constants/app_constants.dart';
// import '../../../core/theme/app_theme.dart';
// import '../../../core/utils/url_utils.dart';
// import '../../viewmodels/portfolio_viewmodel.dart';

// class HeroSection extends StatefulWidget {
//   const HeroSection(
//       {super.key, required this.onViewProjects, required this.onContact});

//   final VoidCallback onViewProjects;
//   final VoidCallback onContact;

//   @override
//   State<HeroSection> createState() => _HeroSectionState();
// }

// class _HeroSectionState extends State<HeroSection>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _particleController;

//   @override
//   void initState() {
//     super.initState();
//     // Drive the particle animation at ~60 fps indefinitely.
//     _particleController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 60),
//     )..repeat();
//   }

//   @override
//   void dispose() {
//     _particleController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final vm = context.read<PortfolioViewModel>();
//     final size = MediaQuery.of(context).size;
//     final isMobile = size.width < 600;

//     return SizedBox(
//       width: double.infinity,
//       height: size.height,
//       child: Stack(
//         children: [
//           // ── Particle Background ────────────────────────────────────────
//           AnimatedBuilder(
//             animation: _particleController,
//             builder: (_, __) => CustomPaint(
//               painter: _ParticlePainter(_particleController.value),
//               size: size,
//             ),
//           ),

//           // ── Gradient Overlay ───────────────────────────────────────────
//           Positioned.fill(
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.transparent,
//                     Theme.of(context).colorScheme.background.withOpacity(0.5),
//                     Theme.of(context).colorScheme.background,
//                   ],
//                   stops: const [0.0, 0.6, 1.0],
//                 ),
//               ),
//             ),
//           ),

//           // ── Hero Content ───────────────────────────────────────────────
//           Center(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 24),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     // Availability badge
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 8),
//                       decoration: BoxDecoration(
//                         color: AppTheme.primary.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(20),
//                         border: Border.all(
//                             color: AppTheme.primary.withOpacity(0.25)),
//                       ),
//                       child: Text(
//                         AppConstants.availabilityBadge,
//                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                               color: AppTheme.primary,
//                               fontWeight: FontWeight.w500,
//                             ),
//                       ),
//                     )
//                         .animate(delay: 200.ms)
//                         .fadeIn(duration: 500.ms)
//                         .scale(begin: const Offset(0.9, 0.9)),

//                     const SizedBox(height: 20),

//                     // Name
//                     Text(
//                       AppConstants.name,
//                       style: Theme.of(context).textTheme.displayLarge?.copyWith(
//                             fontSize: isMobile ? 36 : 64,
//                           ),
//                       textAlign: TextAlign.center,
//                     )
//                         .animate(delay: 300.ms)
//                         .fadeIn(duration: 600.ms)
//                         .slideY(begin: 0.2, end: 0),

//                     const SizedBox(height: 12),

//                     // Role / Title
//                     Text(
//                       AppConstants.title,
//                       style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                             color: AppTheme.primary,
//                           ),
//                       textAlign: TextAlign.center,
//                     )
//                         .animate(delay: 400.ms)
//                         .fadeIn(duration: 600.ms)
//                         .slideY(begin: 0.2, end: 0),

//                     const SizedBox(height: 16),

//                     // Tagline
//                     ConstrainedBox(
//                       constraints: const BoxConstraints(maxWidth: 640),
//                       child: Text(
//                         AppConstants.tagline,
//                         style: Theme.of(context).textTheme.bodyLarge,
//                         textAlign: TextAlign.center,
//                       ),
//                     ).animate(delay: 500.ms).fadeIn(duration: 600.ms),

//                     const SizedBox(height: 36),

//                     // ── CTA Buttons ────────────────────────────────────
//                     Wrap(
//                       spacing: 12,
//                       runSpacing: 12,
//                       alignment: WrapAlignment.center,
//                       children: [
//                         ElevatedButton.icon(
//                           onPressed: widget.onViewProjects,
//                           icon:
//                               const Icon(Icons.arrow_forward_rounded, size: 18),
//                           label: const Text('View Projects'),
//                         ),
//                         OutlinedButton.icon(
//                           onPressed: () =>
//                               UrlUtils.launch(context, AppConstants.resumeUrl),
//                           icon: const Icon(Icons.download_rounded, size: 18),
//                           label: const Text('Download Resume'),
//                           style: OutlinedButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 24, vertical: 14),
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                           ),
//                         ),
//                         OutlinedButton.icon(
//                           onPressed: widget.onContact,
//                           icon:
//                               const Icon(Icons.mail_outline_rounded, size: 18),
//                           label: const Text('Contact Me'),
//                           style: OutlinedButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 24, vertical: 14),
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10)),
//                           ),
//                         ),
//                       ],
//                     )
//                         .animate(delay: 600.ms)
//                         .fadeIn(duration: 600.ms)
//                         .slideY(begin: 0.2, end: 0),

//                     const SizedBox(height: 28),

//                     // ── Social Icons ───────────────────────────────────
//                     _SocialIconRow()
//                         .animate(delay: 700.ms)
//                         .fadeIn(duration: 600.ms),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ── Social Icon Row ────────────────────────────────────────────────────────────
// class _SocialIconRow extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final vm = context.read<PortfolioViewModel>();
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: vm.socialLinks.map((s) {
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 6),
//           child: InkWell(
//             onTap: () => UrlUtils.launch(context, s.url),
//             borderRadius: BorderRadius.circular(40),
//             child: Container(
//               width: 44,
//               height: 44,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Theme.of(context).colorScheme.surfaceVariant,
//                 border:
//                     Border.all(color: Theme.of(context).colorScheme.outline),
//               ),
//               child: Center(
//                 child: s.icon is IconData
//                     ? Icon(s.icon, size: 18)
//                     : FaIcon(s.icon as IconData, size: 16),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }

// // ── Particle Painter ───────────────────────────────────────────────────────────
// // Replicates the web canvas particle network animation using CustomPainter.
// class _ParticlePainter extends CustomPainter {
//   _ParticlePainter(this.time);

//   final double time; // 0.0 → 1.0, loops

//   static final _random = Random(42);
//   static final List<_Particle> _particles = List.generate(50, (_) {
//     return _Particle(
//       x: _random.nextDouble(),
//       y: _random.nextDouble(),
//       vx: (_random.nextDouble() - 0.5) * 0.003,
//       vy: (_random.nextDouble() - 0.5) * 0.003,
//       size: _random.nextDouble() * 2 + 1,
//     );
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     final dotPaint = Paint()..color = AppTheme.primary.withOpacity(0.4);
//     final linePaint = Paint()
//       ..strokeWidth = 0.5
//       ..style = PaintingStyle.stroke;

//     // Update and draw particles
//     for (var p in _particles) {
//       // Move relative to time (normalized velocity * 60 seconds loop)
//       final px = (p.x + p.vx * time * 60) % 1.0;
//       final py = (p.y + p.vy * time * 60) % 1.0;

//       final dx = px * size.width;
//       final dy = py * size.height;

//       // Draw connections between nearby particles
//       for (var other in _particles) {
//         if (other == p) continue;
//         final ox = (other.x + other.vx * time * 60) % 1.0;
//         final oy = (other.y + other.vy * time * 60) % 1.0;

//         final odx = ox * size.width;
//         final ody = oy * size.height;

//         final dist = sqrt(pow(dx - odx, 2) + pow(dy - ody, 2));
//         final maxDist = size.width * 0.12; // ~150 px on 1280 px screen

//         if (dist < maxDist) {
//           linePaint.color =
//               AppTheme.primary.withOpacity(0.12 * (1 - dist / maxDist));
//           canvas.drawLine(Offset(dx, dy), Offset(odx, ody), linePaint);
//         }
//       }

//       // Draw particle dot
//       canvas.drawCircle(Offset(dx, dy), p.size, dotPaint);
//     }
//   }

//   @override
//   bool shouldRepaint(_ParticlePainter old) => old.time != time;
// }

// class _Particle {
//   const _Particle({
//     required this.x,
//     required this.y,
//     required this.vx,
//     required this.vy,
//     required this.size,
//   });

//   final double x, y, vx, vy, size;
// }
// lib/presentation/widgets/hero/hero_section.dart
//
// HeroSection — full-screen intro with particle network background.
// Skills chips (with mini logos) are embedded directly below the social
// icon row so recruiters see tech at a glance without scrolling.

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/url_utils.dart';
import '../../viewmodels/portfolio_viewmodel.dart';

// ── Skill chip data ────────────────────────────────────────────────────────────

class _Skill {
  const _Skill({required this.label, required this.emoji});
  final String label;
  final String emoji; // SVG-free fallback — works on all platforms
}

const List<_Skill> _skills = [
  _Skill(label: 'Flutter', emoji: '🐦'),
  _Skill(label: 'Dart', emoji: '🎯'),
  _Skill(label: 'BLoC', emoji: '🧱'),
  _Skill(label: 'Firebase', emoji: '🔥'),
  _Skill(label: 'Supabase', emoji: '⚡'),
  _Skill(label: 'MongoDB', emoji: '🍃'),
  _Skill(label: 'Flask', emoji: '🌶️'),
  _Skill(label: 'Python', emoji: '🐍'),
  _Skill(label: 'Clean Architecture', emoji: '🏛️'),
  _Skill(label: 'MVVM Architecture', emoji: '🔷'),
  _Skill(label: 'Unit Testing', emoji: '✅'),
];

// ── Hero Section ───────────────────────────────────────────────────────────────

class HeroSection extends StatefulWidget {
  const HeroSection(
      {super.key, required this.onViewProjects, required this.onContact});

  final VoidCallback onViewProjects;
  final VoidCallback onContact;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _particleController;

  @override
  void initState() {
    super.initState();
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )..repeat();
  }

  @override
  void dispose() {
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<PortfolioViewModel>();
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    return SizedBox(
      width: double.infinity,
      height: size.height,
      child: Stack(
        children: [
          // ── Particle Background ──────────────────────────────────────
          AnimatedBuilder(
            animation: _particleController,
            builder: (_, __) => CustomPaint(
              painter: _ParticlePainter(_particleController.value),
              size: size,
            ),
          ),

          // ── Gradient Overlay ─────────────────────────────────────────
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Theme.of(context).colorScheme.background.withOpacity(0.5),
                    Theme.of(context).colorScheme.background,
                  ],
                  stops: const [0.0, 0.6, 1.0],
                ),
              ),
            ),
          ),

          // ── Hero Content ─────────────────────────────────────────────
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Availability badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: AppTheme.primary.withOpacity(0.25)),
                      ),
                      child: Text(
                        AppConstants.availabilityBadge,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    )
                        .animate(delay: 200.ms)
                        .fadeIn(duration: 500.ms)
                        .scale(begin: const Offset(0.9, 0.9)),

                    const SizedBox(height: 20),

                    // Name
                    Text(
                      AppConstants.name,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: isMobile ? 36 : 64,
                          ),
                      textAlign: TextAlign.center,
                    )
                        .animate(delay: 300.ms)
                        .fadeIn(duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 12),

                    // Role / Title
                    Text(
                      AppConstants.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppTheme.primary,
                          ),
                      textAlign: TextAlign.center,
                    )
                        .animate(delay: 400.ms)
                        .fadeIn(duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 16),

                    // Tagline
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: Text(
                        AppConstants.tagline,
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                    ).animate(delay: 500.ms).fadeIn(duration: 600.ms),

                    const SizedBox(height: 36),

                    // ── CTA Buttons ──────────────────────────────────
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: widget.onViewProjects,
                          icon:
                              const Icon(Icons.arrow_forward_rounded, size: 18),
                          label: const Text('View Projects'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () =>
                              UrlUtils.launch(context, AppConstants.resumeUrl),
                          icon: const Icon(Icons.download_rounded, size: 18),
                          label: const Text('Download Resume'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: widget.onContact,
                          icon:
                              const Icon(Icons.mail_outline_rounded, size: 18),
                          label: const Text('Contact Me'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ],
                    )
                        .animate(delay: 600.ms)
                        .fadeIn(duration: 600.ms)
                        .slideY(begin: 0.2, end: 0),

                    const SizedBox(height: 28),

                    // ── Social Icons ─────────────────────────────────
                    _SocialIconRow()
                        .animate(delay: 700.ms)
                        .fadeIn(duration: 600.ms),

                    const SizedBox(height: 28),

                    // ── Divider label ────────────────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 32,
                          height: 1,
                          color: Theme.of(context)
                              .colorScheme
                              .outline
                              .withOpacity(0.5),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'TECH STACK',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    letterSpacing: 0.12,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                    fontSize: 10,
                                  ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 32,
                          height: 1,
                          color: Theme.of(context)
                              .colorScheme
                              .outline
                              .withOpacity(0.5),
                        ),
                      ],
                    ).animate(delay: 800.ms).fadeIn(duration: 500.ms),

                    const SizedBox(height: 16),

                    // ── Skill Chips ──────────────────────────────────
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: _SkillChipsRow(),
                    )
                        .animate(delay: 900.ms)
                        .fadeIn(duration: 600.ms)
                        .slideY(begin: 0.15, end: 0),

                    const SizedBox(height: 28),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Skill Chips Row ────────────────────────────────────────────────────────────

class _SkillChipsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: _skills.asMap().entries.map((entry) {
        return _SkillChip(skill: entry.value, index: entry.key);
      }).toList(),
    );
  }
}

// ── Individual Skill Chip ──────────────────────────────────────────────────────

class _SkillChip extends StatefulWidget {
  const _SkillChip({required this.skill, required this.index});

  final _Skill skill;
  final int index;

  @override
  State<_SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<_SkillChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          // Subtle fill that glows cyan on hover
          color: _hovered
              ? AppTheme.primary.withOpacity(0.10)
              : theme.colorScheme.surfaceVariant.withOpacity(0.7),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _hovered
                ? AppTheme.primary.withOpacity(0.50)
                : theme.colorScheme.outline,
            width: 1,
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  )
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Emoji logo — works cross-platform without extra assets
            Text(
              widget.skill.emoji,
              style: const TextStyle(fontSize: 13),
            ),
            const SizedBox(width: 6),
            // Label
            Text(
              widget.skill.label,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color:
                    _hovered ? AppTheme.primary : theme.colorScheme.onSurface,
                letterSpacing: 0.01,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Social Icon Row ────────────────────────────────────────────────────────────

class _SocialIconRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = context.read<PortfolioViewModel>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: vm.socialLinks.map((s) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: InkWell(
            onTap: () => UrlUtils.launch(context, s.url),
            borderRadius: BorderRadius.circular(40),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.surfaceVariant,
                border:
                    Border.all(color: Theme.of(context).colorScheme.outline),
              ),
              child: Center(
                child: s.icon is IconData
                    ? Icon(s.icon, size: 18)
                    : FaIcon(s.icon as IconData, size: 16),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ── Particle Painter ───────────────────────────────────────────────────────────

class _ParticlePainter extends CustomPainter {
  _ParticlePainter(this.time);

  final double time;

  static final _random = Random(42);
  static final List<_Particle> _particles = List.generate(50, (_) {
    return _Particle(
      x: _random.nextDouble(),
      y: _random.nextDouble(),
      vx: (_random.nextDouble() - 0.5) * 0.003,
      vy: (_random.nextDouble() - 0.5) * 0.003,
      size: _random.nextDouble() * 2 + 1,
    );
  });

  @override
  void paint(Canvas canvas, Size size) {
    final dotPaint = Paint()..color = AppTheme.primary.withOpacity(0.4);
    final linePaint = Paint()
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    for (var p in _particles) {
      final px = (p.x + p.vx * time * 60) % 1.0;
      final py = (p.y + p.vy * time * 60) % 1.0;
      final dx = px * size.width;
      final dy = py * size.height;

      for (var other in _particles) {
        if (other == p) continue;
        final ox = (other.x + other.vx * time * 60) % 1.0;
        final oy = (other.y + other.vy * time * 60) % 1.0;
        final odx = ox * size.width;
        final ody = oy * size.height;

        final dist = sqrt(pow(dx - odx, 2) + pow(dy - ody, 2));
        final maxDist = size.width * 0.12;

        if (dist < maxDist) {
          linePaint.color =
              AppTheme.primary.withOpacity(0.12 * (1 - dist / maxDist));
          canvas.drawLine(Offset(dx, dy), Offset(odx, ody), linePaint);
        }
      }

      canvas.drawCircle(Offset(dx, dy), p.size, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => old.time != time;
}

class _Particle {
  const _Particle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.size,
  });

  final double x, y, vx, vy, size;
}

// lib/presentation/widgets/contact/contact_section.dart
//
// ContactSection — closing "business card" panel.
//
// Desktop layout — two columns separated by a vertical divider:
//   Left  : name · role · availability badge · contact details
//   Right : social link rows (LinkedIn, GitHub, Medium, X)
//
// Mobile layout — single column, divider becomes horizontal.
//
// No form. No ViewModel dependency. Pure display + url_launcher.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/url_utils.dart';
import '../common/section_header.dart';

// ── Social link model ──────────────────────────────────────────────────────────

class _SocialItem {
  const _SocialItem({
    required this.platform,
    required this.handle,
    required this.url,
    required this.icon,
    required this.isFaIcon,
  });
  final String platform;
  final String handle;
  final String url;
  final IconData icon;
  final bool isFaIcon;
}

const List<_SocialItem> _socials = [
  _SocialItem(
    platform: 'LinkedIn',
    handle: 'linkedin.com/in/vishnumate',
    url: 'https://linkedin.com/in/vishnumate',
    icon: FontAwesomeIcons.linkedin,
    isFaIcon: true,
  ),
  _SocialItem(
    platform: 'GitHub',
    handle: 'github.com/VishnuMate27',
    url: 'https://github.com/VishnuMate27',
    icon: FontAwesomeIcons.github,
    isFaIcon: true,
  ),
  _SocialItem(
    platform: 'Medium',
    handle: 'medium.com/@matevishnu27',
    url: 'https://medium.com/@matevishnu27',
    icon: FontAwesomeIcons.medium,
    isFaIcon: true,
  ),
  _SocialItem(
    platform: 'X',
    handle: 'x.com/vishnumate',
    url: 'https://x.com/vishnumate',
    icon: FontAwesomeIcons.xTwitter,
    isFaIcon: true,
  ),
];

// ── Root section ───────────────────────────────────────────────────────────────

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      width: double.infinity,
      // Slightly elevated surface — same as experience section
      color: Theme.of(context).colorScheme.surface.withOpacity(0.5),
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 20 : 80,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section label + title — consistent with rest of app
              const Center(
                child: SectionHeader(
                  title: 'Get in Touch',
                  subtitle: 'Clean code. Zero drama. Ready to join your team.',
                ),
              ),

              // The card
              _BusinessCard(isMobile: isMobile),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Business card container ────────────────────────────────────────────────────

class _BusinessCard extends StatelessWidget {
  const _BusinessCard({required this.isMobile});
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outline),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left panel
                Padding(
                  padding: const EdgeInsets.all(28),
                  child: _LeftPanel()
                      .animate()
                      .fadeIn(duration: 600.ms)
                      .slideY(begin: 0.1, end: 0),
                ),

                // Horizontal divider
                Divider(
                  height: 1,
                  thickness: 1,
                  color: theme.colorScheme.outline,
                ),

                // Right panel
                Padding(
                  padding: const EdgeInsets.all(28),
                  child: _RightPanel()
                      .animate(delay: 150.ms)
                      .fadeIn(duration: 600.ms)
                      .slideY(begin: 0.1, end: 0),
                ),
              ],
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Left panel — name, role, contact details
                  Expanded(
                    flex: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(40),
                      child: _LeftPanel()
                          .animate()
                          .fadeIn(duration: 600.ms)
                          .slideX(begin: -0.1, end: 0),
                    ),
                  ),

                  // Vertical divider
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: theme.colorScheme.outline,
                  ),

                  // Right panel — social links
                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(40),
                      child: _RightPanel()
                          .animate(delay: 150.ms)
                          .fadeIn(duration: 600.ms)
                          .slideX(begin: 0.1, end: 0),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

// ── Left panel ─────────────────────────────────────────────────────────────────
// Name · Role · Availability dot · Contact rows

class _LeftPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Name ──────────────────────────────────────────────────────
        Text(
          AppConstants.name,
          style: theme.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),

        const SizedBox(height: 4),

        // ── Role ───────────────────────────────────────────────────────
        Text(
          AppConstants.title.split('|').first.trim(),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.primary,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 16),

        // ── Availability badge ─────────────────────────────────────────
        _AvailabilityDot(),

        const SizedBox(height: 28),

        // ── Contact detail rows ────────────────────────────────────────
        _ContactRow(
          icon: Icons.email_outlined,
          label: 'Email',
          value: AppConstants.email,
          onTap: (ctx) => UrlUtils.launchEmail(ctx, AppConstants.email),
        ),

        const SizedBox(height: 12),

        _ContactRow(
          icon: Icons.phone_outlined,
          label: 'Phone',
          value: AppConstants.phone,
          onTap: (ctx) => UrlUtils.launchPhone(ctx, AppConstants.phone),
        ),

        const SizedBox(height: 12),

        const _ContactRow(
          icon: Icons.location_on_outlined,
          label: 'Address',
          value: AppConstants.location,
          // No onTap — display only
        ),
      ],
    );
  }
}

// ── Availability dot ───────────────────────────────────────────────────────────

class _AvailabilityDot extends StatefulWidget {
  @override
  State<_AvailabilityDot> createState() => _AvailabilityDotState();
}

class _AvailabilityDotState extends State<_AvailabilityDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF00E676);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Pulsing dot
        AnimatedBuilder(
          animation: _pulse,
          builder: (_, __) => Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: green,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: green.withOpacity(0.5 * _pulse.value),
                  blurRadius: 6 + 4 * _pulse.value,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 8),

        Text(
          AppConstants.availabilityBadge,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: green,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.02,
              ),
        ),
      ],
    );
  }
}

// ── Contact row (icon + label + value) ────────────────────────────────────────

class _ContactRow extends StatefulWidget {
  const _ContactRow({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;

  // Receives BuildContext so url_utils can show SnackBar if needed
  final void Function(BuildContext ctx)? onTap;

  @override
  State<_ContactRow> createState() => _ContactRowState();
}

class _ContactRowState extends State<_ContactRow> {
  bool _hovered = false;

  bool get _tappable => widget.onTap != null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return MouseRegion(
      cursor: _tappable ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) {
        if (_tappable) setState(() => _hovered = true);
      },
      onExit: (_) {
        if (_tappable) setState(() => _hovered = false);
      },
      child: GestureDetector(
        onTap: _tappable ? () => widget.onTap!(context) : null,
        child: Row(
          children: [
            // Icon
            Icon(
              widget.icon,
              size: 16,
              color: _hovered
                  ? AppTheme.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),

            const SizedBox(width: 10),

            // Label (muted)
            Text(
              '${widget.label}:',
              style: theme.textTheme.bodySmall,
            ),

            const SizedBox(width: 6),

            // Value
            Flexible(
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 180),
                style: theme.textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  color:
                      _hovered ? AppTheme.primary : theme.colorScheme.onSurface,
                ),
                child: Text(
                  widget.value,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),

            // Arrow nudge for tappable rows
            if (_tappable) ...[
              const SizedBox(width: 4),
              AnimatedSlide(
                duration: const Duration(milliseconds: 180),
                offset: _hovered ? const Offset(0.2, 0) : Offset.zero,
                child: Icon(
                  Icons.arrow_outward_rounded,
                  size: 13,
                  color: _hovered
                      ? AppTheme.primary
                      : theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Right panel ────────────────────────────────────────────────────────────────
// Social links as full-width rows: icon · platform · handle · arrow

class _RightPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Panel label
        Text(
          'Find me on',
          style: theme.textTheme.bodySmall?.copyWith(
            letterSpacing: 0.1,
          ),
        ),

        const SizedBox(height: 20),

        // Social rows — staggered animation
        ..._socials.asMap().entries.map(
              (e) => Padding(
                padding: EdgeInsets.only(
                  bottom: e.key < _socials.length - 1 ? 10 : 0,
                ),
                child: _SocialRow(item: e.value)
                    .animate(delay: (e.key * 70).ms)
                    .fadeIn(duration: 400.ms)
                    .slideX(begin: 0.1, end: 0),
              ),
            ),
      ],
    );
  }
}

// ── Social row ─────────────────────────────────────────────────────────────────

class _SocialRow extends StatefulWidget {
  const _SocialRow({required this.item});
  final _SocialItem item;

  @override
  State<_SocialRow> createState() => _SocialRowState();
}

class _SocialRowState extends State<_SocialRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => UrlUtils.launch(context, widget.item.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: _hovered
                ? AppTheme.primary.withOpacity(0.06)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _hovered
                  ? AppTheme.primary.withOpacity(0.35)
                  : theme.colorScheme.outline,
            ),
          ),
          child: Row(
            children: [
              // Platform icon
              SizedBox(
                width: 20,
                child: Center(
                  child: widget.item.isFaIcon
                      ? FaIcon(
                          widget.item.icon,
                          size: 15,
                          color: _hovered
                              ? AppTheme.primary
                              : theme.colorScheme.onSurfaceVariant,
                        )
                      : Icon(
                          widget.item.icon,
                          size: 17,
                          color: _hovered
                              ? AppTheme.primary
                              : theme.colorScheme.onSurfaceVariant,
                        ),
                ),
              ),

              const SizedBox(width: 12),

              // Platform name
              Text(
                widget.item.platform,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color:
                      _hovered ? AppTheme.primary : theme.colorScheme.onSurface,
                ),
              ),

              const SizedBox(width: 8),

              // Handle (muted, truncated)
              Expanded(
                child: Text(
                  widget.item.handle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: _hovered
                        ? AppTheme.primary.withOpacity(0.7)
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              // Arrow
              AnimatedSlide(
                duration: const Duration(milliseconds: 200),
                offset: _hovered ? const Offset(0.2, 0) : Offset.zero,
                child: Icon(
                  Icons.arrow_outward_rounded,
                  size: 14,
                  color: _hovered
                      ? AppTheme.primary
                      : theme.colorScheme.onSurfaceVariant.withOpacity(0.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

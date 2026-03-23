// lib/presentation/widgets/navigation/app_navigation.dart
//
// Sticky top navigation bar with desktop links and a mobile drawer.
// Listens to the scroll controller to apply the frosted-glass effect once
// the user scrolls past the hero section.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../viewmodels/portfolio_viewmodel.dart';

class AppNavigation extends StatelessWidget implements PreferredSizeWidget {
  const AppNavigation({
    super.key,
    required this.onSectionTap,
  });

  /// Called when a nav item is tapped; the parent screen scrolls to that index.
  final void Function(int index) onSectionTap;

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PortfolioViewModel>();
    final theme = Theme.of(context);
    final isScrolled = vm.isNavScrolled;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 70,
      decoration: BoxDecoration(
        color: isScrolled
            ? theme.colorScheme.background.withOpacity(0.85)
            : Colors.transparent,
        border: isScrolled
            ? Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outline,
                  width: 0.5,
                ),
              )
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          children: [
            // ── Brand ────────────────────────────────────────────────────
            _BrandLogo(),

            const Spacer(),

            // ── Desktop Nav Links ────────────────────────────────────────
            if (MediaQuery.of(context).size.width >= 900) ...[
              ...List.generate(vm.navItems.length, (i) {
                final isActive = vm.activeSectionIndex == i;
                return _NavButton(
                  label: vm.navItems[i],
                  isActive: isActive,
                  onTap: () => onSectionTap(i),
                );
              }),
              const SizedBox(width: 16),
              // "Let's Talk" CTA
              ElevatedButton(
                onPressed: () => onSectionTap(vm.navItems.length - 1),
                child: const Text("Let's Talk"),
              ),
              const SizedBox(width: 12),
            ],

            // ── Theme Toggle ─────────────────────────────────────────────
            IconButton(
              tooltip: vm.isDarkMode ? 'Switch to light mode' : 'Switch to dark mode',
              icon: Icon(
                vm.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              ),
              onPressed: vm.toggleTheme,
            ),

            // ── Mobile Hamburger ─────────────────────────────────────────
            if (MediaQuery.of(context).size.width < 900) ...[
              IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: vm.toggleMobileMenu,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Brand Logo ─────────────────────────────────────────────────────────────────
class _BrandLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: AppConstants.brandName,
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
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
    );
  }
}

// ── Individual Nav Button ─────────────────────────────────────────────────────
class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isActive
                    ? AppTheme.primary
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
        ),
      ),
    );
  }
}

// ── Mobile Drawer Menu ─────────────────────────────────────────────────────────
class MobileDrawerMenu extends StatelessWidget {
  const MobileDrawerMenu({
    super.key,
    required this.onSectionTap,
  });

  final void Function(int index) onSectionTap;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PortfolioViewModel>();
    final theme = Theme.of(context);

    return Drawer(
      backgroundColor: theme.colorScheme.background,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _BrandLogo(),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () {
                      vm.closeMobileMenu();
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // Nav Items
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: vm.navItems.length,
                itemBuilder: (context, i) {
                  final isActive = vm.activeSectionIndex == i;
                  return ListTile(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    tileColor: isActive ? AppTheme.primary.withOpacity(0.1) : null,
                    title: Text(
                      vm.navItems[i],
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: isActive ? AppTheme.primary : null,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      vm.closeMobileMenu();
                      onSectionTap(i);
                    },
                  );
                },
              ),
            ),

            // CTA
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onSectionTap(vm.navItems.length - 1);
                  },
                  child: const Text("Let's Talk"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

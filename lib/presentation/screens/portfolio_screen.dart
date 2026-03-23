// lib/presentation/screens/portfolio_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/portfolio_viewmodel.dart';
import '../widgets/navigation/app_navigation.dart';
import '../widgets/hero/hero_section.dart';
import '../widgets/about/about_section.dart';
import '../widgets/skills/skills_section.dart';
import '../widgets/projects/projects_section.dart';
import '../widgets/experience/experience_section.dart';
import '../widgets/achievements/achievements_section.dart';
import '../widgets/contact/contact_section.dart';
import '../widgets/footer/footer_widget.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  final ScrollController _scrollController = ScrollController();

  /// One GlobalKey per section so we can measure Y-offsets.
  final List<GlobalKey> _sectionKeys = List.generate(7, (_) => GlobalKey());

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  // ── Scroll listener ──────────────────────────────────────────────────────
  void _onScroll() {
    final vm = context.read<PortfolioViewModel>();
    final offset = _scrollController.offset;

    // Toggle frosted nav when scrolled 50+ px
    vm.setNavScrolled(offset > 50);

    // Determine which section is currently most visible
    final screenHeight = MediaQuery.of(context).size.height;
    for (int i = _sectionKeys.length - 1; i >= 0; i--) {
      final key = _sectionKeys[i];
      final ctx = key.currentContext;
      if (ctx == null) continue;

      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null) continue;

      final pos = box.localToGlobal(Offset.zero);
      if (pos.dy <= screenHeight * 0.5) {
        vm.setActiveSection(i);
        break;
      }
    }
  }

  // ── Smooth scroll to section ─────────────────────────────────────────────
  void _scrollToSection(int index) {
    final key = _sectionKeys[index];
    final ctx = key.currentContext;
    if (ctx == null) return;

    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      alignment: 0.0, // Align top of section to top of viewport
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PortfolioViewModel>();

    return Scaffold(
      // Drawer for mobile nav
      drawer: MobileDrawerMenu(onSectionTap: _scrollToSection),

      // Sticky navigation bar
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppNavigation(onSectionTap: _scrollToSection),
      ),

      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // ── 0: Hero ──────────────────────────────────────────────────
            KeyedSubtree(
              key: _sectionKeys[0],
              child: HeroSection(
                onViewProjects: () => _scrollToSection(3),
                onContact: () => _scrollToSection(6),
              ),
            ),

            // ── 2: Skills ────────────────────────────────────────────────
            // KeyedSubtree(
            //   key: _sectionKeys[2],
            //   child: const SkillsSection(),
            // ),

            // ── 3: Experience ────────────────────────────────────────────
            KeyedSubtree(
              key: _sectionKeys[3],
              child: const ExperienceSection(),
            ),

            // ── 4: Projects ──────────────────────────────────────────────
            KeyedSubtree(
              key: _sectionKeys[4],
              child: const ProjectsSection(),
            ),

            // ── 6: Contact ───────────────────────────────────────────────
            KeyedSubtree(
              key: _sectionKeys[6],
              child: const ContactSection(),
            ),

            // ── Footer ────────────────────────────────────────────────────
            FooterWidget(onSectionTap: _scrollToSection),
          ],
        ),
      ),
    );
  }
}

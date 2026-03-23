// lib/data/repositories/portfolio_repository.dart
//
// Single source of truth for all portfolio content.
// In a real app this could fetch from a CMS or a remote API;
// here it returns local static data so the app works fully offline.

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/portfolio_models.dart';
import '../../core/constants/app_constants.dart';

class PortfolioRepository {
  PortfolioRepository._();

  static final PortfolioRepository instance = PortfolioRepository._();

  // ── Tech Stack (About section) ────────────────────────────────────────────
  List<String> getTechStack() => const [
        'Flutter',
        'Dart',
        'BLoC',
        'Clean Architecture',
        'Firebase',
        'Supabase',
        'REST APIs',
        'GraphQL',
        'Swift',
        'Java',
        'C++',
        'Git',
      ];

  // ── About Stats ───────────────────────────────────────────────────────────
  List<StatItem> getAboutStats() => [
        StatItem(label: 'Years Exp.', value: AppConstants.yearsOfExperience),
        StatItem(label: 'Projects', value: AppConstants.totalProjects),
        StatItem(label: 'Client Sat.', value: AppConstants.clientSatisfaction),
      ];

  // ── Skills ────────────────────────────────────────────────────────────────
  List<SkillCategory> getSkillCategories() => [
        SkillCategory(
          title: 'Languages',
          icon: Icons.code_rounded,
          skills: const ['Dart', 'JavaScript', 'TypeScript', 'Python', 'Swift', 'Java', 'C++'],
        ),
        SkillCategory(
          title: 'Flutter & State Management',
          icon: Icons.phone_android_rounded,
          skills: const ['Flutter', 'BLoC', 'Provider', 'Riverpod', 'GetX', 'MobX'],
        ),
        SkillCategory(
          title: 'Architecture & Patterns',
          icon: Icons.layers_rounded,
          skills: const [
            'Clean Architecture',
            'SOLID',
            'TDD',
            'MVVM',
            'Repository Pattern',
            'Dependency Injection'
          ],
        ),
        SkillCategory(
          title: 'Backend & APIs',
          icon: Icons.dns_rounded,
          skills: const ['REST APIs', 'GraphQL', 'Firebase', 'Supabase', 'Node.js', 'WebSockets'],
        ),
        SkillCategory(
          title: 'Databases',
          icon: Icons.storage_rounded,
          skills: const ['SQLite', 'Hive', 'PostgreSQL', 'MongoDB', 'Firestore', 'Realm'],
        ),
        SkillCategory(
          title: 'DevOps & CI/CD',
          icon: Icons.account_tree_rounded,
          skills: const [
            'Git',
            'GitHub Actions',
            'Fastlane',
            'Codemagic',
            'Docker',
            'App Distribution'
          ],
        ),
      ];

  // ── Skill Stats ───────────────────────────────────────────────────────────
  List<StatItem> getSkillStats() => [
        StatItem(label: 'Frameworks', value: AppConstants.frameworkCount, icon: Icons.widgets_rounded),
        StatItem(label: 'Databases', value: AppConstants.databaseCount, icon: Icons.storage_rounded),
        StatItem(label: 'Tools', value: AppConstants.toolCount, icon: Icons.flash_on_rounded),
        StatItem(
            label: 'Git Commits', value: AppConstants.gitCommits, icon: Icons.merge_type_rounded),
      ];

  // ── Projects ──────────────────────────────────────────────────────────────
  List<Project> getProjects() => [
        const Project(
          title: 'Multilingual Journal with Emotion Analysis',
          description:
              'A sophisticated journaling app with AI-powered emotion detection and multilingual '
              'support. Features include sentiment analysis, mood tracking, and beautiful data '
              'visualizations. Built with Clean Architecture and BLoC pattern.',
          imageUrl:
              'https://images.unsplash.com/photo-1654542645844-590f5b8c146a?w=800&q=80',
          tech: ['Flutter', 'BLoC', 'Clean Architecture', 'Firebase', 'ML Kit', 'i18n'],
          architecture: 'Clean Architecture + BLoC',
          githubUrl: 'https://github.com',
          liveUrl: 'https://example.com',
          highlights: [
            '10+ language support',
            'Real-time emotion tracking',
            '95% accuracy in sentiment analysis',
            'Offline-first architecture',
          ],
        ),
        const Project(
          title: 'Life Goals Tracker with Reverse Timeline',
          description:
              'Revolutionary goal-tracking app with a unique reverse timeline visualization. '
              'Helps users plan long-term goals by working backwards from their target date. '
              'Features include milestone tracking, progress analytics, and motivational insights.',
          imageUrl:
              'https://images.unsplash.com/photo-1543286386-713bdd548da4?w=800&q=80',
          tech: [
            'Flutter',
            'BLoC',
            'Supabase',
            'Local Notifications',
            'Charts',
            'Hive'
          ],
          architecture: 'Clean Architecture + Repository Pattern',
          githubUrl: 'https://github.com',
          liveUrl: 'https://example.com',
          highlights: [
            'Innovative reverse planning',
            'Visual progress tracking',
            'Smart reminders',
            'Cross-platform sync',
          ],
        ),
      ];

  // ── Experience ────────────────────────────────────────────────────────────
  List<WorkExperience> getExperiences() => [
        const WorkExperience(
          title: 'Senior Flutter Developer',
          company: 'TechVision Solutions',
          period: 'Jan 2024 – Present',
          location: 'Remote',
          type: 'Full-time',
          metrics: {
            'Performance': '+40%',
            'Users': '100K+',
            'Bug Reduction': '-45%',
          },
          highlights: [
            'Led development of a fintech app serving 100K+ users with 99.9% uptime',
            'Improved app performance by 40% through advanced optimization techniques',
            'Implemented Clean Architecture reducing code coupling by 60%',
            'Mentored 3 junior developers in Flutter best practices and BLoC pattern',
            'Reduced bug reports by 45% through comprehensive unit and widget testing',
          ],
        ),
        const WorkExperience(
          title: 'Flutter Developer',
          company: 'InnovateLabs Inc.',
          period: 'Jun 2022 – Dec 2023',
          location: 'Bangalore, India',
          type: 'Full-time',
          metrics: {
            'Apps': '5+',
            'Deployments': '20+',
            'API Integrations': '15+',
          },
          highlights: [
            'Developed and launched 5+ production apps from concept to deployment',
            'Integrated complex RESTful APIs and GraphQL endpoints',
            'Implemented Firebase and Supabase for real-time data synchronization',
            'Collaborated with designers to create pixel-perfect UI implementations',
            'Set up CI/CD pipelines using GitHub Actions and Fastlane',
          ],
        ),
      ];

  // ── Achievements ──────────────────────────────────────────────────────────
  List<Achievement> getAchievements() => [
        const Achievement(
          icon: Icons.emoji_events_rounded,
          title: 'Smart India Hackathon Winner',
          year: '2023',
          description:
              'Won national-level hackathon among 10,000+ participants with an AI-powered EdTech solution',
          highlight: 'National Winner',
        ),
        const Achievement(
          icon: Icons.star_rounded,
          title: 'Flutter Excellence Award',
          year: '2023',
          description:
              'Recognized for exceptional contribution to Flutter development and clean architecture practices',
          highlight: 'Industry Recognition',
        ),
        const Achievement(
          icon: Icons.track_changes_rounded,
          title: 'Production App Launch',
          year: '2023',
          description: 'Successfully launched app scaling to 100K+ users with 4.8★ rating on app stores',
          highlight: '100K+ Users',
        ),
        const Achievement(
          icon: Icons.flash_on_rounded,
          title: 'Performance Optimization',
          year: '2024',
          description:
              'Achieved 40% performance improvement in flagship app reducing load times significantly',
          highlight: '40% Faster',
        ),
        const Achievement(
          icon: Icons.article_rounded,
          title: 'Technical Blogger',
          year: '2022–Present',
          description:
              'Published 20+ technical articles on Flutter, Clean Architecture, and mobile best practices',
          highlight: '20+ Articles',
        ),
        const Achievement(
          icon: Icons.workspace_premium_rounded,
          title: 'Open Source Contributor',
          year: '2022–Present',
          description:
              'Active contributor to Flutter packages and open-source projects with 500+ GitHub stars',
          highlight: '500+ Stars',
        ),
      ];

  // ── Certifications ────────────────────────────────────────────────────────
  List<Certification> getCertifications() => [
        const Certification(
          name: 'Flutter & Dart Complete Guide',
          organization: 'Udemy',
          year: '2022',
        ),
        const Certification(
          name: 'Clean Architecture Masterclass',
          organization: 'CodeWithAndrea',
          year: '2023',
        ),
        const Certification(
          name: 'Firebase for Mobile Development',
          organization: 'Google',
          year: '2022',
        ),
      ];

  // ── Social Links ──────────────────────────────────────────────────────────
  List<SocialLink> getSocialLinks() => [
        SocialLink(
          label: 'GitHub',
          url: AppConstants.githubUrl,
          icon: FontAwesomeIcons.github,
        ),
        SocialLink(
          label: 'LinkedIn',
          url: AppConstants.linkedinUrl,
          icon: FontAwesomeIcons.linkedin,
        ),
        SocialLink(
          label: 'Twitter',
          url: AppConstants.twitterUrl,
          icon: FontAwesomeIcons.xTwitter,
        ),
        SocialLink(
          label: 'Email',
          url: 'mailto:${AppConstants.email}',
          icon: Icons.email_outlined,
        ),
      ];

  // ── Nav Items ─────────────────────────────────────────────────────────────
  List<String> getNavItems() => AppConstants.navSections;
}

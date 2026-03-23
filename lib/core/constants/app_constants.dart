// lib/core/constants/app_constants.dart
//
// Central place for all app-wide constants.
// Changing data here propagates throughout the entire app.

class AppConstants {
  AppConstants._(); // Prevent instantiation

  // ── Personal Info ───────────────────────────────────────────────────────────
  static const String name = 'Vishnu Mate';
  static const String brandName = 'Vishnu';
  static const String brandSuffix = '.dev';
  static const String title =
      'Flutter Developer | Clean Architecture | BLoC Specialist';
  static const String tagline =
      'Building production-grade mobile experiences with scalable architecture. '
      'Specialized in crafting performant Flutter apps that scale to millions of users.';
  static const String availabilityBadge =
      'Always looking for the next challenge';

  // ── Contact ─────────────────────────────────────────────────────────────────
  static const String email = 'matevishnu27@gmail.com';
  static const String phone = '+91 9607778479';
  static const String location = 'Bangalore, India';

  // ── Social Links ────────────────────────────────────────────────────────────
  static const String githubUrl = 'https://github.com/VishnuMate27';
  static const String linkedinUrl = 'https://www.linkedin.com/in/vishnumate/';
  static const String twitterUrl = 'https://x.com/vishnumate1';
  static const String resumeUrl = 'https://drive.google.com/file/d/10W4RHGEDwYOqHkIjWWowtvz6BK3CTwoA/view';

  // ── Stats ───────────────────────────────────────────────────────────────────
  static const String yearsOfExperience = '2+';
  static const String totalProjects = '15+';
  static const String clientSatisfaction = '100%';

  // ── Skill Stats ─────────────────────────────────────────────────────────────
  static const String frameworkCount = '8+';
  static const String databaseCount = '6+';
  static const String toolCount = '20+';
  static const String gitCommits = '1000+';

  // ── Navigation Sections ─────────────────────────────────────────────────────
  static const List<String> navSections = [
    'Home',
    // 'About',
    // 'Skills',
    'Projects',
    'Experience',
    // 'Achievements',
    'Contact',
  ];
}

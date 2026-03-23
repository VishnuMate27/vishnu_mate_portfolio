// lib/presentation/viewmodels/portfolio_viewmodel.dart
//
// MVVM ViewModel layer — owned by the UI but depends only on the Repository.
// Uses ChangeNotifier so Provider can rebuild widgets reactively.
// Responsibilities:
//   • Expose all data needed by the screens/widgets
//   • Manage UI state (theme, active section, scroll position, contact form)
//   • Delegate business logic to the repository

import 'package:flutter/material.dart';
import '../../data/models/portfolio_models.dart';
import '../../data/repositories/portfolio_repository.dart';

// ── Contact Form State ─────────────────────────────────────────────────────────
enum ContactFormState { idle, submitting, success, error }

// ── Portfolio ViewModel ────────────────────────────────────────────────────────
class PortfolioViewModel extends ChangeNotifier {
  PortfolioViewModel(this._repo) {
    _init();
  }

  final PortfolioRepository _repo;

  // ── Theme ──────────────────────────────────────────────────────────────────
  bool _isDarkMode = true;
  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // ── Navigation ─────────────────────────────────────────────────────────────
  /// Index of the currently visible section (used to highlight nav items).
  int _activeSectionIndex = 0;
  int get activeSectionIndex => _activeSectionIndex;

  bool _isNavScrolled = false;
  bool get isNavScrolled => _isNavScrolled;

  bool _isMobileMenuOpen = false;
  bool get isMobileMenuOpen => _isMobileMenuOpen;

  void setActiveSection(int index) {
    if (_activeSectionIndex == index) return;
    _activeSectionIndex = index;
    notifyListeners();
  }

  void setNavScrolled(bool scrolled) {
    if (_isNavScrolled == scrolled) return;
    _isNavScrolled = scrolled;
    notifyListeners();
  }

  void toggleMobileMenu() {
    _isMobileMenuOpen = !_isMobileMenuOpen;
    notifyListeners();
  }

  void closeMobileMenu() {
    if (!_isMobileMenuOpen) return;
    _isMobileMenuOpen = false;
    notifyListeners();
  }

  // ── Data (lazy-loaded once from repo) ─────────────────────────────────────
  late final List<String> techStack;
  late final List<StatItem> aboutStats;
  late final List<SkillCategory> skillCategories;
  late final List<StatItem> skillStats;
  late final List<Project> projects;
  late final List<WorkExperience> experiences;
  late final List<Achievement> achievements;
  late final List<Certification> certifications;
  late final List<SocialLink> socialLinks;
  late final List<String> navItems;

  void _init() {
    techStack = _repo.getTechStack();
    aboutStats = _repo.getAboutStats();
    skillCategories = _repo.getSkillCategories();
    skillStats = _repo.getSkillStats();
    projects = _repo.getProjects();
    experiences = _repo.getExperiences();
    achievements = _repo.getAchievements();
    certifications = _repo.getCertifications();
    socialLinks = _repo.getSocialLinks();
    navItems = _repo.getNavItems();
  }

  // ── Contact Form ───────────────────────────────────────────────────────────
  ContactFormData _formData = const ContactFormData(
    name: '',
    email: '',
    subject: '',
    message: '',
  );
  ContactFormData get formData => _formData;

  ContactFormState _contactFormState = ContactFormState.idle;
  ContactFormState get contactFormState => _contactFormState;

  void updateContactField(String field, String value) {
    switch (field) {
      case 'name':
        _formData = _formData.copyWith(name: value);
      case 'email':
        _formData = _formData.copyWith(email: value);
      case 'subject':
        _formData = _formData.copyWith(subject: value);
      case 'message':
        _formData = _formData.copyWith(message: value);
    }
    // No notifyListeners() here; TextField manages its own state via controllers.
  }

  /// Simulates async form submission. In production replace with a real API call.
  Future<void> submitContactForm() async {
    _contactFormState = ContactFormState.submitting;
    notifyListeners();

    try {
      // TODO: Replace with actual API call, e.g.:
      // await ContactRepository.instance.sendMessage(_formData);
      await Future.delayed(const Duration(milliseconds: 1500));

      _contactFormState = ContactFormState.success;
      _formData = const ContactFormData(name: '', email: '', subject: '', message: '');
      notifyListeners();

      // Reset back to idle after 3 seconds.
      await Future.delayed(const Duration(seconds: 3));
      _contactFormState = ContactFormState.idle;
      notifyListeners();
    } catch (_) {
      _contactFormState = ContactFormState.error;
      notifyListeners();
      await Future.delayed(const Duration(seconds: 3));
      _contactFormState = ContactFormState.idle;
      notifyListeners();
    }
  }

  void resetContactForm() {
    _contactFormState = ContactFormState.idle;
    _formData = const ContactFormData(name: '', email: '', subject: '', message: '');
    notifyListeners();
  }
}

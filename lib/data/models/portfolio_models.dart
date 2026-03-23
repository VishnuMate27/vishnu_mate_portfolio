// lib/data/models/portfolio_models.dart
//
// Immutable data models representing the portfolio's domain objects.
// Following clean architecture: data layer models are pure Dart classes.

import 'package:flutter/material.dart';

// ── Skill Category ─────────────────────────────────────────────────────────────
class SkillCategory {
  const SkillCategory({
    required this.title,
    required this.icon,
    required this.skills,
  });

  final String title;
  final IconData icon;
  final List<String> skills;
}

// ── Project ────────────────────────────────────────────────────────────────────
class Project {
  const Project({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.tech,
    required this.architecture,
    required this.githubUrl,
    required this.liveUrl,
    required this.highlights,
  });

  final String title;
  final String description;
  final String imageUrl;
  final List<String> tech;
  final String architecture;
  final String githubUrl;
  final String liveUrl;
  final List<String> highlights;
}

// ── Work Experience ────────────────────────────────────────────────────────────
class WorkExperience {
  const WorkExperience({
    required this.title,
    required this.company,
    required this.period,
    required this.location,
    required this.type,
    required this.highlights,
    required this.metrics,
  });

  final String title;
  final String company;
  final String period;
  final String location;
  final String type;
  final List<String> highlights;

  /// Key-value pairs shown as metric cards (e.g. {'performance': '+40%'})
  final Map<String, String> metrics;
}

// ── Achievement ────────────────────────────────────────────────────────────────
class Achievement {
  const Achievement({
    required this.icon,
    required this.title,
    required this.year,
    required this.description,
    required this.highlight,
  });

  final IconData icon;
  final String title;
  final String year;
  final String description;
  final String highlight;
}

// ── Certification ──────────────────────────────────────────────────────────────
class Certification {
  const Certification({
    required this.name,
    required this.organization,
    required this.year,
  });

  final String name;
  final String organization;
  final String year;
}

// ── Contact Form Data ──────────────────────────────────────────────────────────
class ContactFormData {
  const ContactFormData({
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
  });

  final String name;
  final String email;
  final String subject;
  final String message;

  ContactFormData copyWith({
    String? name,
    String? email,
    String? subject,
    String? message,
  }) {
    return ContactFormData(
      name: name ?? this.name,
      email: email ?? this.email,
      subject: subject ?? this.subject,
      message: message ?? this.message,
    );
  }
}

// ── Stat Item (for summary counters) ──────────────────────────────────────────
class StatItem {
  const StatItem({
    required this.label,
    required this.value,
    this.icon,
  });

  final String label;
  final String value;
  final IconData? icon;
}

// ── Social Link ────────────────────────────────────────────────────────────────
class SocialLink {
  const SocialLink({
    required this.label,
    required this.url,
    required this.icon,
  });

  final String label;
  final String url;
  final IconData icon;
}

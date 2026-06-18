import 'package:flutter/material.dart';

/// A welfare / development scheme category used for filtering.
class SchemeCategory {
  const SchemeCategory({required this.id, required this.label});
  final String id;
  final String label;

  static const all = SchemeCategory(id: 'all', label: 'All Schemes');
  static const healthcare = SchemeCategory(id: 'healthcare', label: 'Healthcare');
  static const education = SchemeCategory(id: 'education', label: 'Education');
  static const agriculture = SchemeCategory(id: 'agriculture', label: 'Agriculture');
  static const skillDev = SchemeCategory(id: 'skill', label: 'Skill Dev');
  static const financial =
      SchemeCategory(id: 'financial', label: 'Financial Inclusion');
  static const socialReform =
      SchemeCategory(id: 'social', label: 'Social Reform');
  static const livelihood = SchemeCategory(id: 'livelihood', label: 'Livelihood');

  static const filterBar = <SchemeCategory>[
    all,
    healthcare,
    education,
    agriculture,
    skillDev,
    financial,
  ];
}

enum SchemeStatus { active, urgent, trending }

enum SchemeAction { applyNow, viewDetails }

/// A government scheme card / detail entity.
class Scheme {
  const Scheme({
    required this.id,
    required this.title,
    required this.summary,
    required this.description,
    required this.category,
    required this.eligibilityLabel,
    required this.eligibilityIcon,
    required this.status,
    required this.action,
    this.bookmarked = false,
    this.featured = false,
    this.benefits = const [],
    this.documentsRequired = const [],
    this.steps = const [],
  });

  final String id;
  final String title;
  final String summary;
  final String description;
  final SchemeCategory category;
  final String eligibilityLabel;
  final IconData eligibilityIcon;
  final SchemeStatus status;
  final SchemeAction action;
  final bool bookmarked;
  final bool featured;
  final List<String> benefits;
  final List<String> documentsRequired;
  final List<String> steps;

  Scheme copyWith({bool? bookmarked}) => Scheme(
        id: id,
        title: title,
        summary: summary,
        description: description,
        category: category,
        eligibilityLabel: eligibilityLabel,
        eligibilityIcon: eligibilityIcon,
        status: status,
        action: action,
        bookmarked: bookmarked ?? this.bookmarked,
        featured: featured,
        benefits: benefits,
        documentsRequired: documentsRequired,
        steps: steps,
      );
}

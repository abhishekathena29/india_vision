import 'package:flutter/material.dart';

enum CourseCategory { vocational, informationTech, softSkills }

enum CourseCta { enrollmentInterest, viewDetails, applyNow }

extension CourseCategoryX on CourseCategory {
  String get label => switch (this) {
        CourseCategory.vocational => 'Vocational',
        CourseCategory.informationTech => 'Information Tech',
        CourseCategory.softSkills => 'Soft Skills',
      };
}

/// A skill-development / training program.
class Course {
  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.duration,
    required this.eligibility,
    required this.placementNote,
    required this.cta,
    this.certified = false,
    this.trending = false,
    this.featured = false,
    this.seatsLimit,
    this.batchInfo,
  });

  final String id;
  final String title;
  final String description;
  final CourseCategory category;
  final String duration;
  final String eligibility;
  final String placementNote;
  final CourseCta cta;
  final bool certified;
  final bool trending;
  final bool featured;
  final int? seatsLimit;
  final String? batchInfo;
}

/// A physical training centre (for the map card).
class TrainingCenter {
  const TrainingCenter({
    required this.id,
    required this.name,
    required this.address,
    required this.region,
  });
  final String id;
  final String name;
  final String address;
  final String region;
}

/// Active filter set for the course list.
class CourseFilter {
  const CourseFilter({
    this.location = 'Delhi NCR',
    this.category,
    this.query = '',
  });
  final String location;
  final CourseCategory? category;
  final String query;

  CourseFilter copyWith({String? location, CourseCategory? category, String? query, bool clearCategory = false}) {
    return CourseFilter(
      location: location ?? this.location,
      category: clearCategory ? null : (category ?? this.category),
      query: query ?? this.query,
    );
  }
}

/// Category accent colours for course badges.
({Color bg, Color fg}) courseTagColors(CourseCategory c) {
  switch (c) {
    case CourseCategory.vocational:
      return (bg: const Color(0xFF70FDA7), fg: const Color(0xFF00522C));
    case CourseCategory.informationTech:
      return (bg: const Color(0xFFBFC2FF), fg: const Color(0xFF3239A3));
    case CourseCategory.softSkills:
      return (bg: const Color(0xFFFFDCC2), fg: const Color(0xFF6D3A00));
  }
}

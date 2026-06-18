import 'package:flutter/material.dart';

enum DocStatus { availableOnline, reviewNeeded, electionSpecial, familyDoc }

enum DocSecondaryType { checklist, findBooth, eligibility, steps }

/// An essential identity document (Aadhaar, PAN, Voter ID, Ration Card).
class IdentityDocument {
  const IdentityDocument({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.icon,
    required this.primaryCta,
    required this.secondaryCta,
    required this.secondaryType,
    this.checklist = const [],
    this.steps = const [],
  });

  final String id;
  final String title;
  final String description;
  final DocStatus status;
  final IconData icon;
  final String primaryCta;
  final String secondaryCta;
  final DocSecondaryType secondaryType;
  final List<String> checklist;
  final List<String> steps;
}

/// A document-safety tip.
class DocTip {
  const DocTip({required this.id, required this.title, required this.body, required this.icon});
  final String id;
  final String title;
  final String body;
  final IconData icon;
}

/// A national helpline number.
class Helpline {
  const Helpline({required this.id, required this.label, required this.number});
  final String id;
  final String label;
  final String number;
}

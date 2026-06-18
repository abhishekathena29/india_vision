import 'package:flutter/material.dart';
import '../models/scheme.dart';

/// Mock data source. Swap this implementation for a real API client
/// (http/dio) without touching the repository or providers.
class SchemesRemoteSource {
  Future<List<Scheme>> fetchSchemes() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const [
      Scheme(
        id: 'pmkvy',
        title: 'Pradhan Mantri Kaushal Vikas Yojana',
        summary: 'Skill certification scheme for sustainable livelihoods.',
        description:
            'Flagship skill-certification scheme enabling youth to take up '
            'industry-relevant training and earn a livelihood.',
        category: SchemeCategory.livelihood,
        eligibilityLabel: 'Youth (18-35 years)',
        eligibilityIcon: Icons.groups,
        status: SchemeStatus.active,
        action: SchemeAction.viewDetails,
        featured: true,
        benefits: ['Free certification', 'Monetary reward', 'Placement support'],
        documentsRequired: ['Aadhaar Card', 'Bank passbook', 'Passport photo'],
        steps: ['Register online', 'Choose a training centre', 'Complete assessment'],
      ),
      Scheme(
        id: 'jan-dhan',
        title: 'Jan Dhan Yojana - Phase 2',
        summary: 'Financial inclusion program for bank account access.',
        description:
            'National mission for financial inclusion ensuring affordable '
            'access to banking, remittance, credit and insurance.',
        category: SchemeCategory.financial,
        eligibilityLabel: 'All citizens',
        eligibilityIcon: Icons.account_balance_wallet,
        status: SchemeStatus.urgent,
        action: SchemeAction.viewDetails,
      ),
      Scheme(
        id: 'ssa',
        title: 'Sarva Shiksha Abhiyan',
        summary: 'Free and compulsory elementary education for all children.',
        description:
            'Universalize elementary education by providing free and '
            'compulsory education to all children aged 6-14 years.',
        category: SchemeCategory.education,
        eligibilityLabel: 'Children (6-14 years)',
        eligibilityIcon: Icons.groups,
        status: SchemeStatus.active,
        action: SchemeAction.applyNow,
      ),
      Scheme(
        id: 'ayushman',
        title: 'Ayushman Bharat',
        summary: 'Health cover of up to ₹5 lakh per family per year.',
        description:
            'Health cover of up to ₹5 lakh per family per year for secondary '
            'and tertiary care hospitalization for BPL families.',
        category: SchemeCategory.healthcare,
        eligibilityLabel: 'BPL Families',
        eligibilityIcon: Icons.person,
        status: SchemeStatus.active,
        action: SchemeAction.viewDetails,
      ),
      Scheme(
        id: 'pm-kisan',
        title: 'PM-Kisan Samman Nidhi',
        summary: 'Direct income support of ₹6,000 per year to farmers.',
        description:
            'Direct income support of ₹6,000 per year in three equal '
            'installments to all landholding farmer families.',
        category: SchemeCategory.agriculture,
        eligibilityLabel: 'Small & Marginal Farmers',
        eligibilityIcon: Icons.agriculture,
        status: SchemeStatus.active,
        action: SchemeAction.applyNow,
      ),
      Scheme(
        id: 'stand-up',
        title: 'Stand Up India',
        summary: 'Bank loans between ₹10 lakh and ₹1 crore for entrepreneurs.',
        description:
            'Facilitates bank loans between ₹10 lakh and ₹1 crore to at least '
            'one SC/ST and one woman borrower per bank branch.',
        category: SchemeCategory.socialReform,
        eligibilityLabel: 'SC/ST & Women Entrepreneurs',
        eligibilityIcon: Icons.female,
        status: SchemeStatus.active,
        action: SchemeAction.applyNow,
      ),
    ];
  }
}

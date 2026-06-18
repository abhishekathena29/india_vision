import 'package:flutter/material.dart';
import '../models/document_models.dart';

/// Mock source for the Identity Guide.
class DocumentsRemoteSource {
  Future<List<IdentityDocument>> fetchDocuments() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const [
      IdentityDocument(
        id: 'aadhaar',
        title: 'Aadhaar Card',
        description:
            'Unique identity for every Indian resident. Essential for all '
            'government subsidies.',
        status: DocStatus.availableOnline,
        icon: Icons.badge,
        primaryCta: 'Learn How to Apply',
        secondaryCta: 'Documents Checklist',
        secondaryType: DocSecondaryType.checklist,
        checklist: ['Proof of identity', 'Proof of address', 'Date of birth proof'],
        steps: ['Visit an Aadhaar centre', 'Submit documents', 'Biometric capture'],
      ),
      IdentityDocument(
        id: 'pan',
        title: 'PAN Card',
        description:
            'Permanent Account Number for financial transactions and tax filing.',
        status: DocStatus.reviewNeeded,
        icon: Icons.credit_card,
        primaryCta: 'Apply Now',
        secondaryCta: 'Checklist',
        secondaryType: DocSecondaryType.checklist,
        checklist: ['Aadhaar Card', 'Passport photo', 'Proof of address'],
      ),
      IdentityDocument(
        id: 'voter',
        title: 'Voter ID (EPIC)',
        description:
            'Empower your voice. Register as a voter for upcoming regional '
            'elections.',
        status: DocStatus.electionSpecial,
        icon: Icons.how_to_vote,
        primaryCta: 'Registration Steps',
        secondaryCta: 'Find Booth',
        secondaryType: DocSecondaryType.findBooth,
        steps: ['Fill Form 6 online', 'Upload documents', 'Verification by BLO'],
      ),
      IdentityDocument(
        id: 'ration',
        title: 'Ration Card',
        description:
            'Ensuring food security and identity proof for essential commodities.',
        status: DocStatus.familyDoc,
        icon: Icons.restaurant,
        primaryCta: 'Apply for Ration Card',
        secondaryCta: 'Eligibility Criteria',
        secondaryType: DocSecondaryType.eligibility,
        checklist: ['Family photo', 'Address proof', 'Income certificate'],
      ),
    ];
  }

  List<DocTip> fetchTips() => const [
        DocTip(
          id: 't1',
          title: 'Never share OTPs',
          body: 'Government officials never ask for your Aadhaar OTP over a phone call.',
          icon: Icons.lock,
        ),
        DocTip(
          id: 't2',
          title: 'Use DigiLocker',
          body:
              'Store digital copies of your IDs in the government-approved '
              'DigiLocker app for easy access.',
          icon: Icons.cloud_done,
        ),
      ];

  List<Helpline> fetchHelplines() => const [
        Helpline(id: 'h1', label: 'Aadhaar Helpline', number: '1947'),
        Helpline(id: 'h2', label: 'Voter Helpline', number: '1950'),
      ];
}

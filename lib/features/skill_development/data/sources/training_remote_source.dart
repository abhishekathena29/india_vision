import '../models/course.dart';

/// Mock source for skill-development programs and centres.
class TrainingRemoteSource {
  Future<List<Course>> fetchCourses() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const [
      Course(
        id: 'tailoring',
        title: 'Tailoring & Apparel Design',
        description:
            'Professional training in garment construction, embroidery, and '
            'textile management for self-employment.',
        category: CourseCategory.vocational,
        duration: '6 Months',
        eligibility: '8th Pass+',
        placementNote: '100% Placement',
        cta: CourseCta.enrollmentInterest,
        certified: true,
      ),
      Course(
        id: 'data-entry',
        title: 'Data Entry & Office Mgmt',
        description:
            'Certification in MS Office, basic accounting, and digital literacy '
            'for corporate office roles.',
        category: CourseCategory.informationTech,
        duration: '3 Months',
        eligibility: '10th Pass+',
        placementNote: 'Corporate Tie-ups',
        cta: CourseCta.viewDetails,
        trending: true,
      ),
      Course(
        id: 'soft-skills',
        title: 'Communication & Soft Skills',
        description:
            'Essential workshop covering interview preparation, professional '
            'etiquette, and personality development. Open to all students.',
        category: CourseCategory.softSkills,
        duration: 'Weekend Batches',
        eligibility: 'All students',
        placementNote: 'Limited to 20 seats',
        cta: CourseCta.applyNow,
        featured: true,
        seatsLimit: 20,
        batchInfo: 'Weekend Batches',
      ),
    ];
  }

  Future<List<TrainingCenter>> fetchCenters() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return const [
      TrainingCenter(
          id: 'c1',
          name: 'IVF Skill Centre - Rohini',
          address: 'Sector 7, Rohini',
          region: 'Delhi NCR'),
      TrainingCenter(
          id: 'c2',
          name: 'IVF Skill Centre - Noida',
          address: 'Sector 62, Noida',
          region: 'Delhi NCR'),
    ];
  }
}

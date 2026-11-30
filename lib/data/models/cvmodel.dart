class CvAnalysisModel {
  final PersonalInformation personalInformation;
  final String? professionalSummary;
  final CareerInformation careerInformation;
  final List<SkillItem> skills;
  final List<LanguageItem> languages;
  final List<WorkExperienceItem> workExperience;
  final List<EducationItem> education;
  final List<ProjectItem> projects;
  final List<CertificationItem> certifications;
  final List<String> achievements;
  final List<String> publications;
  final List<String> volunteerExperience;
  final List<String> additionalInformation;
  final List<String> keywords;
  final ExtractionMetadata extractionMetadata;

  const CvAnalysisModel({
    required this.personalInformation,
    this.professionalSummary,
    required this.careerInformation,
    this.skills = const [],
    this.languages = const [],
    this.workExperience = const [],
    this.education = const [],
    this.projects = const [],
    this.certifications = const [],
    this.achievements = const [],
    this.publications = const [],
    this.volunteerExperience = const [],
    this.additionalInformation = const [],
    this.keywords = const [],
    required this.extractionMetadata,
  });

  /// حساب نسبة قوة واكتمال السيرة الذاتية المستخرجة (0 - 100)
  int get profileStrengthScore {
    int score = 0;
    if ((personalInformation.fullName ?? '').isNotEmpty) score += 10;
    if ((personalInformation.email ?? '').isNotEmpty) score += 5;
    if ((personalInformation.linkedinUrl ?? '').isNotEmpty ||
        (personalInformation.githubUrl ?? '').isNotEmpty) {
      score += 10;
    }
    if ((professionalSummary ?? '').isNotEmpty) score += 15;
    if ((careerInformation.currentJobTitle ?? '').isNotEmpty) score += 10;
    if (skills.isNotEmpty) score += 20;
    if (workExperience.isNotEmpty) score += 15;
    if (education.isNotEmpty) score += 10;
    if (projects.isNotEmpty || certifications.isNotEmpty) score += 5;
    return score.clamp(0, 100);
  }

  factory CvAnalysisModel.fromJson(Map<String, dynamic> json) {
    return CvAnalysisModel(
      personalInformation: PersonalInformation.fromJson(
        json['personal_information'] as Map<String, dynamic>? ?? {},
      ),
      professionalSummary: json['professional_summary'] as String?,
      careerInformation: CareerInformation.fromJson(
        json['career_information'] as Map<String, dynamic>? ?? {},
      ),
      skills: (json['skills'] as List<dynamic>? ?? [])
          .map((e) => SkillItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      languages: (json['languages'] as List<dynamic>? ?? [])
          .map((e) => LanguageItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      workExperience: (json['work_experience'] as List<dynamic>? ?? [])
          .map((e) => WorkExperienceItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      education: (json['education'] as List<dynamic>? ?? [])
          .map((e) => EducationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      projects: (json['projects'] as List<dynamic>? ?? [])
          .map((e) => ProjectItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      certifications: (json['certifications'] as List<dynamic>? ?? [])
          .map((e) => CertificationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      achievements: List<String>.from(json['achievements'] ?? []),
      publications: List<String>.from(json['publications'] ?? []),
      volunteerExperience: List<String>.from(json['volunteer_experience'] ?? []),
      additionalInformation: List<String>.from(json['additional_information'] ?? []),
      keywords: List<String>.from(json['keywords'] ?? []),
      extractionMetadata: ExtractionMetadata.fromJson(
        json['extraction_metadata'] as Map<String, dynamic>? ?? {},
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'personal_information': personalInformation.toJson(),
        'professional_summary': professionalSummary,
        'career_information': careerInformation.toJson(),
        'skills': skills.map((e) => e.toJson()).toList(),
        'languages': languages.map((e) => e.toJson()).toList(),
        'work_experience': workExperience.map((e) => e.toJson()).toList(),
        'education': education.map((e) => e.toJson()).toList(),
        'projects': projects.map((e) => e.toJson()).toList(),
        'certifications': certifications.map((e) => e.toJson()).toList(),
        'achievements': achievements,
        'publications': publications,
        'volunteer_experience': volunteerExperience,
        'additional_information': additionalInformation,
        'keywords': keywords,
        'extraction_metadata': extractionMetadata.toJson(),
      };
}

class PersonalInformation {
  final String? fullName;
  final String? email;
  final String? phone;
  final String? location;
  final String? linkedinUrl;
  final String? githubUrl;
  final String? portfolioUrl;

  const PersonalInformation({
    this.fullName,
    this.email,
    this.phone,
    this.location,
    this.linkedinUrl,
    this.githubUrl,
    this.portfolioUrl,
  });

  factory PersonalInformation.fromJson(Map<String, dynamic> json) =>
      PersonalInformation(
        fullName: json['full_name'] as String?,
        email: json['email'] as String?,
        phone: json['phone'] as String?,
        location: json['location'] as String?,
        linkedinUrl: json['linkedin_url'] as String?,
        githubUrl: json['github_url'] as String?,
        portfolioUrl: json['portfolio_url'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'full_name': fullName,
        'email': email,
        'phone': phone,
        'location': location,
        'linkedin_url': linkedinUrl,
        'github_url': githubUrl,
        'portfolio_url': portfolioUrl,
      };
}

class CareerInformation {
  final String? currentJobTitle;
  final List<String> targetJobTitles;
  final String? seniorityLevel;
  final num? totalExperienceYears;

  const CareerInformation({
    this.currentJobTitle,
    this.targetJobTitles = const [],
    this.seniorityLevel,
    this.totalExperienceYears,
  });

  factory CareerInformation.fromJson(Map<String, dynamic> json) =>
      CareerInformation(
        currentJobTitle: json['current_job_title'] as String?,
        targetJobTitles: List<String>.from(json['target_job_titles'] ?? []),
        seniorityLevel: json['seniority_level'] as String?,
        totalExperienceYears: json['total_experience_years'] as num?,
      );

  Map<String, dynamic> toJson() => {
        'current_job_title': currentJobTitle,
        'target_job_titles': targetJobTitles,
        'seniority_level': seniorityLevel,
        'total_experience_years': totalExperienceYears,
      };
}

class SkillItem {
  final String? name;
  final String? category;
  final String? proficiency;
  final String? evidence;

  const SkillItem({this.name, this.category, this.proficiency, this.evidence});

  factory SkillItem.fromJson(Map<String, dynamic> json) => SkillItem(
        name: json['name'] as String?,
        category: json['category'] as String?,
        proficiency: json['proficiency'] as String?,
        evidence: json['evidence'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'category': category,
        'proficiency': proficiency,
        'evidence': evidence,
      };
}

class LanguageItem {
  final String? name;
  final String? proficiency;

  const LanguageItem({this.name, this.proficiency});

  factory LanguageItem.fromJson(Map<String, dynamic> json) => LanguageItem(
        name: json['name'] as String?,
        proficiency: json['proficiency'] as String?,
      );

  Map<String, dynamic> toJson() => {'name': name, 'proficiency': proficiency};
}

class WorkExperienceItem {
  final String? jobTitle;
  final String? company;
  final String? location;
  final String? employmentType;
  final String? startDate;
  final String? endDate;
  final bool? isCurrent;
  final String? description;
  final List<String> responsibilities;
  final List<String> achievements;
  final List<String> technologies;
  final String? evidence;

  const WorkExperienceItem({
    this.jobTitle,
    this.company,
    this.location,
    this.employmentType,
    this.startDate,
    this.endDate,
    this.isCurrent,
    this.description,
    this.responsibilities = const [],
    this.achievements = const [],
    this.technologies = const [],
    this.evidence,
  });

  factory WorkExperienceItem.fromJson(Map<String, dynamic> json) =>
      WorkExperienceItem(
        jobTitle: json['job_title'] as String?,
        company: json['company'] as String?,
        location: json['location'] as String?,
        employmentType: json['employment_type'] as String?,
        startDate: json['start_date'] as String?,
        endDate: json['end_date'] as String?,
        isCurrent: json['is_current'] as bool?,
        description: json['description'] as String?,
        responsibilities: List<String>.from(json['responsibilities'] ?? []),
        achievements: List<String>.from(json['achievements'] ?? []),
        technologies: List<String>.from(json['technologies'] ?? []),
        evidence: json['evidence'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'job_title': jobTitle,
        'company': company,
        'location': location,
        'employment_type': employmentType,
        'start_date': startDate,
        'end_date': endDate,
        'is_current': isCurrent,
        'description': description,
        'responsibilities': responsibilities,
        'achievements': achievements,
        'technologies': technologies,
        'evidence': evidence,
      };
}

class EducationItem {
  final String? degree;
  final String? fieldOfStudy;
  final String? institution;
  final String? educationLevel;
  final String? startDate;
  final String? endDate;
  final String? grade;

  const EducationItem({
    this.degree,
    this.fieldOfStudy,
    this.institution,
    this.educationLevel,
    this.startDate,
    this.endDate,
    this.grade,
  });

  factory EducationItem.fromJson(Map<String, dynamic> json) => EducationItem(
        degree: json['degree'] as String?,
        fieldOfStudy: json['field_of_study'] as String?,
        institution: json['institution'] as String?,
        educationLevel: json['education_level'] as String?,
        startDate: json['start_date'] as String?,
        endDate: json['end_date'] as String?,
        grade: json['grade'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'degree': degree,
        'field_of_study': fieldOfStudy,
        'institution': institution,
        'education_level': educationLevel,
        'start_date': startDate,
        'end_date': endDate,
        'grade': grade,
      };
}

class ProjectItem {
  final String? name;
  final String? description;
  final String? role;
  final List<String> technologies;
  final List<String> responsibilities;
  final List<String> achievements;
  final String? projectUrl;

  const ProjectItem({
    this.name,
    this.description,
    this.role,
    this.technologies = const [],
    this.responsibilities = const [],
    this.achievements = const [],
    this.projectUrl,
  });

  factory ProjectItem.fromJson(Map<String, dynamic> json) => ProjectItem(
        name: json['name'] as String?,
        description: json['description'] as String?,
        role: json['role'] as String?,
        technologies: List<String>.from(json['technologies'] ?? []),
        responsibilities: List<String>.from(json['responsibilities'] ?? []),
        achievements: List<String>.from(json['achievements'] ?? []),
        projectUrl: json['project_url'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'role': role,
        'technologies': technologies,
        'responsibilities': responsibilities,
        'achievements': achievements,
        'project_url': projectUrl,
      };
}

class CertificationItem {
  final String? name;
  final String? issuer;
  final String? issueDate;
  final String? expirationDate;
  final String? credentialUrl;

  const CertificationItem({
    this.name,
    this.issuer,
    this.issueDate,
    this.expirationDate,
    this.credentialUrl,
  });

  factory CertificationItem.fromJson(Map<String, dynamic> json) =>
      CertificationItem(
        name: json['name'] as String?,
        issuer: json['issuer'] as String?,
        issueDate: json['issue_date'] as String?,
        expirationDate: json['expiration_date'] as String?,
        credentialUrl: json['credential_url'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'issuer': issuer,
        'issue_date': issueDate,
        'expiration_date': expirationDate,
        'credential_url': credentialUrl,
      };
}

class ExtractionMetadata {
  final String? documentLanguage;
  final int? pagesProcessed;
  final List<String> extractionWarnings;

  const ExtractionMetadata({
    this.documentLanguage,
    this.pagesProcessed,
    this.extractionWarnings = const [],
  });

  factory ExtractionMetadata.fromJson(Map<String, dynamic> json) =>
      ExtractionMetadata(
        documentLanguage: json['document_language'] as String?,
        pagesProcessed: json['pages_processed'] as int?,
        extractionWarnings:
            List<String>.from(json['extraction_warnings'] ?? []),
      );

  Map<String, dynamic> toJson() => {
        'document_language': documentLanguage,
        'pages_processed': pagesProcessed,
        'extraction_warnings': extractionWarnings,
      };
}
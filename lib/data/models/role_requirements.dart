enum SkillImportance { must, nice }

enum ExperienceLevel {
  fresher('Fresher', '0–1 years'),
  junior('Junior', '1–3 years'),
  mid('Mid-level', '3–5 years'),
  senior('Senior', '5–8 years'),
  lead('Lead / Staff', '8+ years');

  const ExperienceLevel(this.label, this.range);
  final String label;
  final String range;
}

enum InterviewLanguage {
  english('English', 'Questions and voice in English', 'en'),
  arabic('Arabic', 'Questions and voice in Arabic', 'ar'),
  mixed('Mixed', 'Switches by topic', 'mixed');

  const InterviewLanguage(this.label, this.hint, this.code);
  final String label;
  final String hint;
  final String code;
}

/// What the user selected. Sent to the Python backend as JSON.
class RoleRequirements {
  const RoleRequirements({
    required this.jobTitle,
    required this.experience,
    required this.language,
    required this.skills,
  });

  final String jobTitle;
  final ExperienceLevel experience;
  final InterviewLanguage language;
  final Map<String, SkillImportance> skills;

  Map<String, dynamic> toJson() => {
        'job_title': jobTitle,
        'experience': experience.name,
        'interview_language': language.code,
        'skills': skills.entries
            .map((e) => {'name': e.key, 'importance': e.value.name})
            .toList(),
      };
}
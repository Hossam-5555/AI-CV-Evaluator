enum SkillStatus { matched, partial, missing }

class SkillGap {
  const SkillGap({
    required this.id,
    required this.title,
    required this.status,
    required this.statusLabel,
    this.summary,
  });

  final String id;
  final String title;
  final SkillStatus status;
  final String statusLabel;
  final String? summary;
}

class GapAnalysisSummary {
  const GapAnalysisSummary({
    required this.alignmentPercent,
    required this.matchedCount,
    required this.partialCount,
    required this.gapCount,
    required this.roleTitle,
    required this.company,
    required this.skills,
  });

  final double alignmentPercent;
  final int matchedCount;
  final int partialCount;
  final int gapCount;
  final String roleTitle;
  final String company;
  final List<SkillGap> skills;

  int get totalCount => skills.length;
}

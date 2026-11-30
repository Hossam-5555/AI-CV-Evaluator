import 'skill_gap.dart';

class RubricBar {
  const RubricBar({
    required this.label,
    required this.value,
    required this.summary,
    required this.colorKey,
  });

  final String label;
  final double value;
  final String summary;

  /// 'primary' | 'purple' | 'success'
  final String colorKey;
}

class ReadinessReport {
  const ReadinessReport({
    required this.company,
    required this.roleTitle,
    required this.overallPercent,
    required this.benchmarkLabel,
    required this.confidenceLabel,
    required this.rubricBars,
    required this.evidenceItems,
  });

  final String company;
  final String roleTitle;
  final double overallPercent;
  final String benchmarkLabel;
  final String confidenceLabel;
  final List<RubricBar> rubricBars;
  final List<SkillGap> evidenceItems;
}

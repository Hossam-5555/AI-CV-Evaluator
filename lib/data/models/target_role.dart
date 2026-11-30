enum RigorLevel { seniorL5, staffL6, foundingArchitect }

class TargetRole {
  const TargetRole({
    required this.jobTitle,
    required this.company,
    required this.rubricDescription,
    required this.rigorLevel,
    this.cvFileName,
    this.cvReady = false,
    this.extractedSignals,
  });

  final String jobTitle;
  final String company;
  final String rubricDescription;
  final RigorLevel rigorLevel;
  final String? cvFileName;
  final bool cvReady;
  final String? extractedSignals;

  TargetRole copyWith({
    String? jobTitle,
    String? company,
    String? rubricDescription,
    RigorLevel? rigorLevel,
    String? cvFileName,
    bool? cvReady,
    String? extractedSignals,
  }) {
    return TargetRole(
      jobTitle: jobTitle ?? this.jobTitle,
      company: company ?? this.company,
      rubricDescription: rubricDescription ?? this.rubricDescription,
      rigorLevel: rigorLevel ?? this.rigorLevel,
      cvFileName: cvFileName ?? this.cvFileName,
      cvReady: cvReady ?? this.cvReady,
      extractedSignals: extractedSignals ?? this.extractedSignals,
    );
  }
}

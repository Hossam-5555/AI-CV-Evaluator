class SimulationResult {
  const SimulationResult({
    required this.id,
    required this.roleTitle,
    required this.company,
    required this.dateLabel,
    required this.readinessPercent,
    required this.statusLabel,
    required this.architecture,
    required this.concurrency,
    required this.reliability,
    this.companyInitial,
  });

  final String id;
  final String roleTitle;
  final String company;
  final String dateLabel;
  final double readinessPercent;
  final String statusLabel;
  final double architecture;
  final double concurrency;
  final double reliability;
  final String? companyInitial;
}

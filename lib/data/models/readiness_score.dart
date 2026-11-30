class MetricScore {
  const MetricScore({
    required this.label,
    required this.value,
    this.delta,
  });

  final String label;
  final double value;
  final double? delta;
}

class ReadinessScore {
  const ReadinessScore({
    required this.overall,
    required this.label,
    required this.metrics,
  });

  final double overall;
  final String label;
  final List<MetricScore> metrics;
}

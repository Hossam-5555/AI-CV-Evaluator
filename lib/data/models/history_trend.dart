class HistoryTrendPoint {
  const HistoryTrendPoint({required this.day, required this.score});

  final int day;
  final double score;
}

class HistoryTrend {
  const HistoryTrend({
    required this.latestScore,
    required this.deltaPercent,
    required this.totalSessions,
    required this.historicalAvg,
    required this.benchmarkTier,
    required this.points,
  });

  final double latestScore;
  final double deltaPercent;
  final int totalSessions;
  final double historicalAvg;
  final String benchmarkTier;
  final List<HistoryTrendPoint> points;
}

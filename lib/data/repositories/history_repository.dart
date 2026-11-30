import '../../core/constants/app_constants.dart';
import '../models/history_trend.dart';
import '../models/simulation_result.dart';

class HistoryBundle {
  const HistoryBundle({
    required this.trend,
    required this.simulations,
  });

  final HistoryTrend trend;
  final List<SimulationResult> simulations;
}

class HistoryRepository {
  Future<HistoryBundle> fetchHistory() async {
    // TODO: GET /history via ApiService
    await Future<void>.delayed(AppConstants.mockLatency);
    return HistoryBundle(
      trend: HistoryTrend(
        latestScore: 87,
        deltaPercent: 9.4,
        totalSessions: 11,
        historicalAvg: 86,
        benchmarkTier: 'L6 / Senior Benchmark Tier',
        points: List.generate(
          12,
          (i) => HistoryTrendPoint(
            day: i,
            score: 72 + (i * 1.4) + (i.isEven ? 2 : -1),
          ),
        ),
      ),
      simulations: const [
        SimulationResult(
          id: 'h1',
          roleTitle: 'Staff Mobile Architect',
          company: 'Uber',
          dateLabel: '28 Apr',
          readinessPercent: 87,
          statusLabel: '87% Readiness',
          architecture: 90,
          concurrency: 85,
          reliability: 88,
          companyInitial: 'U',
        ),
        SimulationResult(
          id: 'h2',
          roleTitle: 'Observability Platform Lead',
          company: 'Datadog',
          dateLabel: '22 Apr',
          readinessPercent: 84,
          statusLabel: '84% Readiness',
          architecture: 86,
          concurrency: 82,
          reliability: 85,
          companyInitial: 'D',
        ),
        SimulationResult(
          id: 'h3',
          roleTitle: 'Distributed Systems Engineer',
          company: 'Meta',
          dateLabel: '15 Apr',
          readinessPercent: 91,
          statusLabel: '91% Readiness',
          architecture: 93,
          concurrency: 90,
          reliability: 89,
          companyInitial: 'M',
        ),
        SimulationResult(
          id: 'h4',
          roleTitle: 'Payments Infrastructure',
          company: 'Stripe',
          dateLabel: '08 Apr',
          readinessPercent: 79,
          statusLabel: '79% Readiness',
          architecture: 80,
          concurrency: 76,
          reliability: 82,
          companyInitial: 'S',
        ),
      ],
    );
  }
}

import '../../core/constants/app_constants.dart';
import '../models/readiness_score.dart';
import '../models/simulation_result.dart';
import '../models/target_role.dart';

class HomeDashboard {
  const HomeDashboard({
    required this.readiness,
    required this.targetRole,
    required this.recentSimulations,
  });

  final ReadinessScore readiness;
  final TargetRole targetRole;
  final List<SimulationResult> recentSimulations;
}

/// Mock home data — replace with [ApiService] calls later.
class HomeRepository {
  Future<HomeDashboard> fetchDashboard() async {
    // TODO: GET /dashboard via ApiService
    await Future<void>.delayed(AppConstants.mockLatency);
    return const HomeDashboard(
      readiness: ReadinessScore(
        overall: 87,
        label: 'Strong Senior Hire',
        metrics: [
          MetricScore(label: 'System Design', value: 94, delta: 4),
          MetricScore(label: 'Concurrency', value: 88, delta: 8),
          MetricScore(label: 'Reliability', value: 90, delta: 2),
        ],
      ),
      targetRole: TargetRole(
        jobTitle: 'Senior Distributed Systems Engineer',
        company: 'Stripe',
        rubricDescription:
            'Scale core payment transaction ledger under peak load.',
        rigorLevel: RigorLevel.staffL6,
        cvReady: true,
      ),
      recentSimulations: [
        SimulationResult(
          id: 'sim-1',
          roleTitle: 'Staff Mobile Architect',
          company: 'Uber',
          dateLabel: '28 Apr',
          readinessPercent: 87,
          statusLabel: 'Verified',
          architecture: 90,
          concurrency: 85,
          reliability: 88,
          companyInitial: 'U',
        ),
        SimulationResult(
          id: 'sim-2',
          roleTitle: 'Platform Reliability Lead',
          company: 'Datadog',
          dateLabel: '22 Apr',
          readinessPercent: 82,
          statusLabel: 'Verified',
          architecture: 84,
          concurrency: 80,
          reliability: 86,
          companyInitial: 'D',
        ),
      ],
    );
  }
}

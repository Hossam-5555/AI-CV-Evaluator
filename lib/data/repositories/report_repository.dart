import '../../core/constants/app_constants.dart';
import '../models/readiness_report.dart';
import '../models/skill_gap.dart';

class ReportRepository {
  Future<ReadinessReport> fetchReport({String? simulationId}) async {
    // TODO: GET /reports/{id} via ApiService
    await Future<void>.delayed(AppConstants.mockLatency);
    return const ReadinessReport(
      company: 'Stripe',
      roleTitle: 'Senior Distributed Systems Engineer',
      overallPercent: 91,
      benchmarkLabel: 'Staff Benchmark',
      confidenceLabel: 'Validated',
      rubricBars: [
        RubricBar(
          label: 'System Architecture & Modularity',
          value: 94,
          summary: 'Clear ownership of modular service boundaries.',
          colorKey: 'primary',
        ),
        RubricBar(
          label: 'Distributed Concurrency & Locks',
          value: 88,
          summary: 'Solid locking strategies; deepen partition edge cases.',
          colorKey: 'purple',
        ),
        RubricBar(
          label: 'Partition Reliability & Failover',
          value: 90,
          summary: 'Strong failover narrative with measurable SLIs.',
          colorKey: 'success',
        ),
      ],
      evidenceItems: [
        SkillGap(
          id: 'e1',
          title: 'Distributed Consensus',
          status: SkillStatus.matched,
          statusLabel: 'Verified',
          summary: 'Strong CV evidence in production consensus systems.',
        ),
        SkillGap(
          id: 'e2',
          title: 'Postgres Concurrency',
          status: SkillStatus.partial,
          statusLabel: 'Partial',
          summary: 'Partial evidence — deepen lock starvation mitigations.',
        ),
        SkillGap(
          id: 'e3',
          title: 'Raft Partition Healing',
          status: SkillStatus.missing,
          statusLabel: 'Gap',
          summary: 'Critical gap flagged during simulation Q4.',
        ),
      ],
    );
  }
}

import '../../core/constants/app_constants.dart';
import '../models/skill_gap.dart';

class GapRepository {
  Future<GapAnalysisSummary> fetchGapAnalysis() async {
    // TODO: GET /gap-analysis via ApiService after CV + role are submitted
    await Future<void>.delayed(AppConstants.mockLatency);
    return const GapAnalysisSummary(
      alignmentPercent: 56,
      matchedCount: 3,
      partialCount: 3,
      gapCount: 2,
      roleTitle: 'Senior Distributed Systems Engineer',
      company: 'Stripe',
      skills: [
        SkillGap(
          id: 's1',
          title: 'Distributed Consensus',
          status: SkillStatus.matched,
          statusLabel: 'Verified Evidence',
          summary: 'Strong CV evidence in production consensus systems.',
        ),
        SkillGap(
          id: 's2',
          title: 'Event-Driven Architecture',
          status: SkillStatus.matched,
          statusLabel: 'Verified Evidence',
          summary: 'Kafka + outbox patterns documented in recent roles.',
        ),
        SkillGap(
          id: 's3',
          title: 'Multi-Region Failover',
          status: SkillStatus.matched,
          statusLabel: 'Verified Evidence',
          summary: 'Active-active design ownership at prior employer.',
        ),
        SkillGap(
          id: 's4',
          title: 'Postgres Concurrency & Locking Internals',
          status: SkillStatus.partial,
          statusLabel: 'Partial Evidence',
          summary: 'Mentions MVCC; missing lock starvation mitigations.',
        ),
        SkillGap(
          id: 's5',
          title: 'Idempotent Payment Pipelines',
          status: SkillStatus.partial,
          statusLabel: 'Partial Evidence',
          summary: 'Some retry logic; no ledger-level idempotency keys.',
        ),
        SkillGap(
          id: 's6',
          title: 'Backpressure & Rate Limiting',
          status: SkillStatus.partial,
          statusLabel: 'Partial Evidence',
          summary: 'Gateway limits only; no queue-depth shedding.',
        ),
        SkillGap(
          id: 's7',
          title: 'Raft Cluster Partition Healing',
          status: SkillStatus.missing,
          statusLabel: 'Critical Gap',
          summary: 'No evidence of partition healing playbooks.',
        ),
        SkillGap(
          id: 's8',
          title: 'Chaos Experiment Ownership',
          status: SkillStatus.missing,
          statusLabel: 'Critical Gap',
          summary: 'No chaos / fault-injection ownership listed.',
        ),
      ],
    );
  }
}

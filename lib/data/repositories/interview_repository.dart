import '../../core/constants/app_constants.dart';
import '../models/interview_question.dart';

class InterviewRepository {
  Future<List<InterviewQuestion>> fetchQuestions() async {
    // TODO: GET /simulations/{id}/questions via ApiService
    await Future<void>.delayed(AppConstants.mockLatency);
    return const [
      InterviewQuestion(
        id: 'q1',
        index: 1,
        total: 5,
        category: 'System Architecture',
        prompt:
            'How would you design a multi-region payment ledger that '
            'guarantees exactly-once credit under network partitions?',
        options: [
          InterviewOption(
            id: 'a',
            label: 'A',
            text:
                'Use a single primary region with async replication and '
                'manual failover runbooks.',
          ),
          InterviewOption(
            id: 'b',
            label: 'B',
            text:
                'Shard by account with quorum writes, idempotency keys, and '
                'conflict-free compensating transactions.',
          ),
          InterviewOption(
            id: 'c',
            label: 'C',
            text:
                'Rely on client retries with exponential backoff only; '
                'store balances in Redis.',
          ),
          InterviewOption(
            id: 'd',
            label: 'D',
            text:
                'Serialize all writes through a global mutex service to '
                'avoid concurrent mutation.',
          ),
        ],
      ),
      InterviewQuestion(
        id: 'q2',
        index: 2,
        total: 5,
        category: 'Reliability',
        prompt:
            'A downstream dependency starts returning 30% 503s. What is your '
            'first production-safe mitigation?',
        options: [
          InterviewOption(
            id: 'a',
            label: 'A',
            text: 'Increase timeout to 60s and disable circuit breakers.',
          ),
          InterviewOption(
            id: 'b',
            label: 'B',
            text:
                'Shed load with adaptive concurrency limits, serve stale '
                'reads where safe, page on-call.',
          ),
          InterviewOption(
            id: 'c',
            label: 'C',
            text: 'Restart all pods immediately across every region.',
          ),
          InterviewOption(
            id: 'd',
            label: 'D',
            text: 'Switch DNS to a cold standby without health checks.',
          ),
        ],
      ),
      InterviewQuestion(
        id: 'q3',
        index: 3,
        total: 5,
        category: 'Concurrency & Locking',
        prompt:
            'How do you prevent cascade table bloat and lock starvation when '
            'thousands of workers compete for row-level locks on a hot ledger '
            'partition?',
        options: [
          InterviewOption(
            id: 'a',
            label: 'A',
            text:
                'Widen lock scopes to table-level to reduce lock manager '
                'overhead.',
          ),
          InterviewOption(
            id: 'b',
            label: 'B',
            text:
                'Use SKIP LOCKED queues, partition hot keys, and bound '
                'transaction duration with advisory locks.',
          ),
          InterviewOption(
            id: 'c',
            label: 'C',
            text: 'Disable autovacuum and run VACUUM FULL nightly.',
          ),
          InterviewOption(
            id: 'd',
            label: 'D',
            text:
                'Serialize all workers through a single Redis lock with '
                'no TTL.',
          ),
        ],
      ),
      InterviewQuestion(
        id: 'q4',
        index: 4,
        total: 5,
        category: 'Distributed Systems',
        prompt:
            'Your Raft cluster loses majority in one AZ. How do you heal '
            'without dual-primary risk?',
        options: [
          InterviewOption(
            id: 'a',
            label: 'A',
            text: 'Force-promote a minority node with --force-new-cluster.',
          ),
          InterviewOption(
            id: 'b',
            label: 'B',
            text:
                'Wait for quorum restore, use pre-vote, and only reconfigure '
                'membership after durable catch-up.',
          ),
          InterviewOption(
            id: 'c',
            label: 'C',
            text: 'Write to both old and new leaders until DNS converges.',
          ),
          InterviewOption(
            id: 'd',
            label: 'D',
            text: 'Disable Raft and switch to async gossip replication.',
          ),
        ],
      ),
      InterviewQuestion(
        id: 'q5',
        index: 5,
        total: 5,
        category: 'Observability',
        prompt:
            'How do you prove a concurrency fix reduced lock wait time in '
            'production without flaky dashboards?',
        options: [
          InterviewOption(
            id: 'a',
            label: 'A',
            text: 'Compare average CPU before/after over a weekend.',
          ),
          InterviewOption(
            id: 'b',
            label: 'B',
            text:
                'Use histogram SLIs for lock wait p95/p99 with canary + '
                'holdout, and annotate deploy markers.',
          ),
          InterviewOption(
            id: 'c',
            label: 'C',
            text: 'Rely on anecdotal on-call notes in Slack.',
          ),
          InterviewOption(
            id: 'd',
            label: 'D',
            text: 'Only look at request count — higher is always better.',
          ),
        ],
      ),
    ];
  }

  Future<void> submitAnswer({
    required String questionId,
    required String optionId,
  }) async {
    // TODO: POST /simulations/answers via ApiService
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
}

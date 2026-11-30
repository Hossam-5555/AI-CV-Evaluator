import '../../core/constants/app_constants.dart';
import '../models/target_role.dart';

class RoleRepository {
  Future<TargetRole> fetchCurrentRole() async {
    // TODO: GET /roles/current via ApiService
    await Future<void>.delayed(AppConstants.mockLatency);
    return const TargetRole(
      jobTitle: 'Senior Distributed Systems Engineer',
      company: 'Stripe',
      rubricDescription:
          'Scale core payment transaction ledger; design for multi-region '
          'failover, idempotent writes, and sub-50ms p99 under peak load.',
      rigorLevel: RigorLevel.staffL6,
      cvFileName: 'Alex_Chen_Staff_Systems_CV.pdf',
      cvReady: true,
      extractedSignals:
          'Extracted 14 systems architecture & concurrency signals',
    );
  }

  Future<TargetRole> saveRole(TargetRole role) async {
    // TODO: POST /roles via ApiService
    await Future<void>.delayed(AppConstants.mockLatency);
    return role;
  }

  Future<String?> pickCvFile() async {
    // TODO: Real CV upload + parsing — file_picker selected path should be
    // uploaded to the backend and signals extracted server-side.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return 'Alex_Chen_Staff_Systems_CV.pdf';
  }
}

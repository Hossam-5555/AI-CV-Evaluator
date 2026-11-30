import 'package:get/get.dart';

import '../data/models/readiness_report.dart';
import '../data/models/skill_gap.dart';
import '../data/models/view_state.dart';
import '../data/repositories/report_repository.dart';

class ReportController extends GetxController {
  ReportController({ReportRepository? repository})
      : _repository = repository ?? ReportRepository();

  final ReportRepository _repository;

  final state = const ViewState<ReadinessReport>.loading().obs;
  final selectedEvidenceId = RxnString();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    state.value = const ViewState.loading();
    try {
      final args = Get.arguments as Map<String, dynamic>?;
      final id = args?['simulationId'] as String?;
      final report = await _repository.fetchReport(simulationId: id);
      state.value = ViewState.success(report);
      if (report.evidenceItems.isNotEmpty) {
        selectedEvidenceId.value = report.evidenceItems.first.id;
      }
    } catch (e) {
      state.value = ViewState.error(
        'Failed to load report: @error'.trParams({'error': '$e'}),
      );
    }
  }

  void selectEvidence(String id) => selectedEvidenceId.value = id;

  SkillGap? selectedEvidence(ReadinessReport report) {
    if (report.evidenceItems.isEmpty) return null;
    final id = selectedEvidenceId.value;
    return report.evidenceItems.cast<SkillGap?>().firstWhere(
          (e) => e?.id == id,
          orElse: () => report.evidenceItems.first,
        );
  }

  void share() {
    // TODO: Wire platform share sheet once reports are persisted on backend.
    Get.snackbar('Share'.tr, 'Report sharing will be available soon.'.tr);
  }
}

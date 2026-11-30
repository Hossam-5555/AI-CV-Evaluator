import 'package:get/get.dart';

import '../core/routes/app_routes.dart';
import '../data/models/skill_gap.dart';
import '../data/models/view_state.dart';
import '../data/repositories/gap_repository.dart';

enum GapFilter { all, matched, partial, missing }

class GapAnalysisController extends GetxController {
  GapAnalysisController({GapRepository? repository})
      : _repository = repository ?? GapRepository();

  final GapRepository _repository;

  final state = const ViewState<GapAnalysisSummary>.loading().obs;
  final filter = GapFilter.all.obs;
  final selectedSkillId = RxnString();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    state.value = const ViewState.loading();
    try {
      final data = await _repository.fetchGapAnalysis();
      if (data.skills.isEmpty) {
        state.value = ViewState.empty('No competencies extracted.'.tr);
      } else {
        state.value = ViewState.success(data);
        selectedSkillId.value = data.skills.first.id;
      }
    } catch (e) {
      state.value = ViewState.error(
        'Failed to load gap analysis: @error'.trParams({'error': '$e'}),
      );
    }
  }

  void setFilter(GapFilter value) => filter.value = value;

  void selectSkill(String id) => selectedSkillId.value = id;

  List<SkillGap> filteredSkills(GapAnalysisSummary summary) {
    return switch (filter.value) {
      GapFilter.all => summary.skills,
      GapFilter.matched =>
        summary.skills.where((s) => s.status == SkillStatus.matched).toList(),
      GapFilter.partial =>
        summary.skills.where((s) => s.status == SkillStatus.partial).toList(),
      GapFilter.missing =>
        summary.skills.where((s) => s.status == SkillStatus.missing).toList(),
    };
  }

  SkillGap? selectedSkill(GapAnalysisSummary summary) {
    if (summary.skills.isEmpty) return null;
    final id = selectedSkillId.value;
    return summary.skills.cast<SkillGap?>().firstWhere(
          (s) => s?.id == id,
          orElse: () => summary.skills.first,
        );
  }

  void launchSimulation() => Get.toNamed(AppRoutes.interview);
}

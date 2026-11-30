import 'package:get/get.dart';

import '../core/routes/app_routes.dart';
import '../data/models/view_state.dart';
import '../data/repositories/history_repository.dart';

class HistoryController extends GetxController {
  HistoryController({HistoryRepository? repository})
      : _repository = repository ?? HistoryRepository();

  final HistoryRepository _repository;

  final state = const ViewState<HistoryBundle>.loading().obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    state.value = const ViewState.loading();
    try {
      final data = await _repository.fetchHistory();
      if (data.simulations.isEmpty) {
        state.value = ViewState.empty('No completed simulations yet.'.tr);
      } else {
        state.value = ViewState.success(data);
      }
    } catch (e) {
      state.value = ViewState.error(
        'Failed to load history: @error'.trParams({'error': '$e'}),
      );
    }
  }

  void openReport(String id) => Get.toNamed(
        AppRoutes.report,
        arguments: {'simulationId': id},
      );
}

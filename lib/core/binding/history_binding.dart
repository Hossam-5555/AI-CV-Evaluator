import 'package:get/get.dart';

import '../../controller/history_controller.dart';
import '../../data/repositories/history_repository.dart';

class HistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HistoryRepository>(HistoryRepository.new, fenix: true);
    Get.lazyPut<HistoryController>(
      () => HistoryController(repository: Get.find<HistoryRepository>()),
    );
  }
}

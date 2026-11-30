import 'package:get/get.dart';

import '../../controller/report_controller.dart';
import '../../data/repositories/report_repository.dart';

class ReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReportRepository>(ReportRepository.new, fenix: true);
    Get.lazyPut<ReportController>(
      () => ReportController(repository: Get.find<ReportRepository>()),
    );
  }
}

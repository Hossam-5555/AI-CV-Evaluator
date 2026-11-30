import 'package:get/get.dart';

import '../../controller/gap_analysis_controller.dart';
import '../../data/repositories/gap_repository.dart';

class GapAnalysisBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GapRepository>(GapRepository.new, fenix: true);
    Get.lazyPut<GapAnalysisController>(
      () => GapAnalysisController(repository: Get.find<GapRepository>()),
    );
  }
}

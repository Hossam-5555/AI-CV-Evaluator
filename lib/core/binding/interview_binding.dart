import 'package:get/get.dart';

import '../../controller/interview_controller.dart';
import '../../data/repositories/interview_repository.dart';

class InterviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InterviewRepository>(InterviewRepository.new, fenix: true);
    Get.lazyPut<InterviewController>(
      () => InterviewController(repository: Get.find<InterviewRepository>()),
    );
  }
}

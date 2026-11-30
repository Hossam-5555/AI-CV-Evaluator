import 'package:get/get.dart';

import '../../controller/profile_controller.dart';
import '../../data/repositories/profile_repository.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileRepository>(ProfileRepository.new, fenix: true);
    Get.lazyPut<ProfileController>(
      () => ProfileController(repository: Get.find<ProfileRepository>()),
    );
  }
}

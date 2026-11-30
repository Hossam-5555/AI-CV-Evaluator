import 'package:get/get.dart';

import '../../controller/history_controller.dart';
import '../../controller/home_controller.dart';
import '../../controller/profile_controller.dart';
import '../../controller/role_setup_controller.dart';
import '../../controller/shell_controller.dart';
import '../../data/repositories/history_repository.dart';
import '../../data/repositories/home_repository.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/repositories/role_repository.dart';
import '../../data/services/api_service.dart';

class ShellBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiService>(ApiService.new, fenix: true);
    Get.lazyPut<HomeRepository>(HomeRepository.new, fenix: true);
    Get.lazyPut<RoleRepository>(RoleRepository.new, fenix: true);
    Get.lazyPut<HistoryRepository>(HistoryRepository.new, fenix: true);
    Get.lazyPut<ProfileRepository>(ProfileRepository.new, fenix: true);

    Get.lazyPut<ShellController>(ShellController.new);
    Get.lazyPut<HomeController>(
      () => HomeController(repository: Get.find<HomeRepository>()),
      fenix: true,
    );
    Get.lazyPut<RoleSetupController>(
      () => RoleSetupController( ),
      fenix: true,
    );
    Get.lazyPut<HistoryController>(
      () => HistoryController(repository: Get.find<HistoryRepository>()),
      fenix: true,
    );
    Get.lazyPut<ProfileController>(
      () => ProfileController(repository: Get.find<ProfileRepository>()),
      fenix: true,
    );
  }
}

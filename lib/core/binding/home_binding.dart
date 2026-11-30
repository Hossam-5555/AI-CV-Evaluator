import 'package:get/get.dart';

import '../../controller/home_controller.dart';
import '../../data/repositories/home_repository.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeRepository>(HomeRepository.new, fenix: true);
    Get.lazyPut<HomeController>(
      () => HomeController(repository: Get.find<HomeRepository>()),
    );
  }
}

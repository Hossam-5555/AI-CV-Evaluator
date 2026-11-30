import 'package:final1/controller/role_setup_controller.dart';
import 'package:get/get.dart';


class RoleSetupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoleSetupController>(() => RoleSetupController());
  }
}
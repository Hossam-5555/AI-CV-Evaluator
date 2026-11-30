import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../core/routes/app_routes.dart';
import '../core/services/myservices.dart';

class AuthController extends GetxController {
  AuthController({Myservisec? services})
      : _services = services ?? Get.find<Myservisec>();

  final Myservisec _services;

  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController nameController;

  final isLoading = false.obs;
  final obscurePassword = true.obs;
  final isSignUp = false.obs;

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    nameController = TextEditingController();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.onClose();
  }

  void toggleObscure() => obscurePassword.toggle();

  Future<void> login() async {
    // TODO: Real authentication against Python REST API.
    isLoading.value = true;
    await Future<void>.delayed(AppConstants.mockLatency);
    await _services.sharedPreferences.setBool(
      AppConstants.keyIsLoggedIn,
      true,
    );
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.shell);
  }

  Future<void> signUp() async {
    // TODO: Real sign-up against Python REST API.
    isLoading.value = true;
    await Future<void>.delayed(AppConstants.mockLatency);
    await _services.sharedPreferences.setBool(
      AppConstants.keyIsLoggedIn,
      true,
    );
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.shell);
  }

  void goToSignUp() => Get.toNamed(AppRoutes.signup);

  void goToLogin() => Get.offNamed(AppRoutes.login);
}

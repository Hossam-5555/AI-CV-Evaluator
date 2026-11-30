import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/auth_controller.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/responsive/responsive_builder.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/primary_button.dart';

class SignupScreen extends GetView<AuthController> {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_rounded,
            textDirection: TextDirection.ltr,
          ),
          onPressed: controller.goToLogin,
        ),
      ),
      body: SafeArea(
        child: ResponsiveBuilder(
          builder: (context, constraints, isTablet) {
            final padding = responsivePadding(constraints.maxWidth);
            final form = _SignupForm();

            if (isTablet) {
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: SingleChildScrollView(
                    padding: padding,
                    child: form,
                  ),
                ),
              );
            }

            return SingleChildScrollView(
              padding: padding,
              child: form,
            );
          },
        ),
      ),
    );
  }
}

class _SignupForm extends GetView<AuthController> {
  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Create account'.tr,
          style: styles.displayMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Join @appName and calibrate your technical readiness.'.trParams({
            'appName': AppConstants.appName,
          }),
          style: styles.bodyMedium,
        ),
        const SizedBox(height: 28),
        AppCard(
          child: Column(
            children: [
              AppTextField(
                label: 'Full name'.tr,
                controller: controller.nameController,
                hint: 'Alex Rivera'.tr,
              ),
              const SizedBox(height: 14),
              AppTextField(
                label: 'Email'.tr,
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
                hint: 'you@company.com'.tr,
              ),
              const SizedBox(height: 14),
              Obx(
                () => AppTextField(
                  label: 'Password'.tr,
                  controller: controller.passwordController,
                  obscureText: controller.obscurePassword.value,
                  hint: '••••••••',
                  suffix: IconButton(
                    icon: Icon(
                      controller.obscurePassword.value
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: colors.textMuted,
                    ),
                    onPressed: controller.toggleObscure,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Obx(
                () => PrimaryButton(
                  // TODO: Real sign-up against Python REST API
                  label: 'Create account'.tr,
                  isLoading: controller.isLoading.value,
                  onPressed: controller.signUp,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: TextButton(
            onPressed: controller.goToLogin,
            child: Text(
              'Already have an account? Sign in'.tr,
              style: styles.bodyMedium.copyWith(color: colors.primary),
            ),
          ),
        ),
      ],
    );
  }
}

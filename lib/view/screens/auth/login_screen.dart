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

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ResponsiveBuilder(
          builder: (context, constraints, isTablet) {
            final padding = responsivePadding(constraints.maxWidth);
            final form = _LoginForm();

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

class _LoginForm extends GetView<AuthController> {
  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 32),
        Text(
          AppConstants.appName.tr,
          style: styles.displayMedium.copyWith(color: colors.primary),
        ),
        const SizedBox(height: 8),
        Text(
          'AI-powered technical interview simulator'.tr,
          style: styles.bodyMedium,
        ),
        const SizedBox(height: 36),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome back'.tr, style: styles.headlineMedium),
              const SizedBox(height: 4),
              Text(
                // TODO: Real authentication against Python REST API
                'Sign in to continue your readiness journey'.tr,
                style: styles.bodySmall,
              ),
              const SizedBox(height: 20),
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
                  label: 'Sign in'.tr,
                  isLoading: controller.isLoading.value,
                  onPressed: controller.login,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: TextButton(
            onPressed: controller.goToSignUp,
            child: Text.rich(
              TextSpan(
                text: "Don't have an account? ".tr,
                style: styles.bodyMedium,
                children: [
                  TextSpan(
                    text: 'Sign up'.tr,
                    style: styles.labelLarge.copyWith(
                      color: colors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

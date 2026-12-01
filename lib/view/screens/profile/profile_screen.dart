import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/profile_controller.dart';
import '../../../core/localization/changlocal.dart';
import '../../../core/responsive/responsive_builder.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/user_profile.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../widgets/app_card.dart';
import '../../widgets/state_views.dart';
import '../../widgets/status_chip.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localeController = Get.find<LocalController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile & Settings'.tr),
        actions: [
          _SettingsMenu(localeController: localeController),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Obx(() {
          final s = controller.state.value;
          if (s.isLoading) return const LoadingStateView();
          if (s.isError) {
            return ErrorStateView(
              message: s.message!,
              onRetry: controller.load,
            );
          }
          if (s.data == null) {
            return EmptyStateView(title: 'No profile'.tr);
          }
          return _ProfileBody(profile: s.data!);
        }),
      ),
    );
  }
}

/// 3-dot menu in the AppBar holding the language and theme options.
class _SettingsMenu extends StatelessWidget {
  const _SettingsMenu({required this.localeController});

  final LocalController localeController;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    PopupMenuItem<VoidCallback> option({
      required String label,
      required bool selected,
      required VoidCallback onTap,
    }) {
      return PopupMenuItem<VoidCallback>(
        value: onTap,
        child: Row(
          children: [
            Expanded(child: Text(label, style: styles.bodyMedium)),
            if (selected)
              Icon(Icons.check_rounded, size: 18, color: colors.primary),
          ],
        ),
      );
    }

    PopupMenuItem<VoidCallback> heading(String text) {
      return PopupMenuItem<VoidCallback>(
        enabled: false,
        height: 32,
        child: Text(
          text,
          style: styles.labelMedium.copyWith(color: colors.textMuted),
        ),
      );
    }

    return PopupMenuButton<VoidCallback>(
      borderRadius: BorderRadius.circular(20),
      tooltip: 'Settings'.tr,
      icon: const Icon(Icons.more_vert_rounded),
      onSelected: (action) => action(),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      itemBuilder: (_) {
        final currentLang = localeController.language.languageCode;
        final currentTheme = localeController.selectedTheme.value;

        return <PopupMenuEntry<VoidCallback>>[
          heading('Language'.tr),
          option(
            label: 'English'.tr,
            selected: currentLang == 'en',
            onTap: () => localeController.changeLang('en'),
          ),
          option(
            label: 'العربية'.tr,
            selected: currentLang == 'ar',
            onTap: () => localeController.changeLang('ar'),
          ),
          const PopupMenuDivider(),
          heading('Theme'.tr),
          for (final theme in const ['System', 'Light', 'Dark'])
            option(
              label: theme.tr,
              selected: currentTheme == theme,
              onTap: () => localeController.changeTheme(theme),
            ),
        ];
      },
    );
  }
}

class _ProfileBody extends GetView<ProfileController> {
  const _ProfileBody({required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return ResponsiveBuilder(
      builder: (context, constraints, isTablet) {
        final padding = responsivePadding(constraints.maxWidth);

        final header = AppCard(
          child: Row(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: colors.primarySoft,
                child: Text(
                  profile.name
                      .split(' ')
                      .map((e) => e.isNotEmpty ? e[0] : '')
                      .take(2)
                      .join(),
                  style: styles.headlineMedium.copyWith(color: colors.primary),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.name,
                      style: styles.headlineMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      profile.title.tr,
                      style: styles.bodyMedium.copyWith(
                        color: colors.textSecondary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    StatusChip(
                      label: profile.tierBadge.tr,
                      tone: StatusChipTone.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );

        final personalInfo = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Personal Information'.tr, style: styles.headlineSmall),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InfoRow(
                    icon: Icons.person_outline_rounded,
                    label: 'Full name'.tr,
                    value: profile.name,
                  ),
                  const Divider(height: 24),
                  _InfoRow(
                    icon: Icons.work_outline_rounded,
                    label: 'Title'.tr,
                    value: profile.title.tr,
                  ),
                  const Divider(height: 24),
                  _InfoRow(
                    icon: Icons.workspace_premium_outlined,
                    label: 'Tier'.tr,
                    value: profile.tierBadge.tr,
                  ),
                  const Divider(height: 24),
                  _InfoRow(
                    icon: Icons.email_outlined,
                    label: 'Email'.tr,
                    value: 'Hossam@example.com',
                  ),
                  const Divider(height: 24),
                  _InfoRow(
                    icon: Icons.verified_rounded,
                    label: 'Calibration'.tr,
                    value: 'Verified'.tr,
                    valueColor: colors.success,
                  ),
                ],
              ),
            ),
          ],
        );

        final audioSection = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('AI Audio & Interview Voice'.tr, style: styles.headlineSmall),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Interviewer Voice'.tr, style: styles.labelMedium),
                  const SizedBox(height: 8),
                  Obx(
                    () => DropdownButtonFormField<String>(
                      initialValue: controller.interviewerVoice.value,
                      isExpanded: true,
                      dropdownColor: colors.cardElevated,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsetsDirectional.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      items: ProfileRepository.interviewerVoices
                          .map(
                            (v) => DropdownMenuItem<String>(
                              value: v,
                              child: Text(
                                v.tr,
                                style: styles.bodyMedium.copyWith(
                                  color: colors.primary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) controller.setInterviewerVoice(v);
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Obx(
                    () => _SettingsSwitch(
                      title: 'Autoplay Question Audio'.tr,
                      subtitle: 'Play AI voice when a question loads'.tr,
                      value: controller.autoplayAudio.value,
                      onChanged: controller.setAutoplay,
                    ),
                  ),
                  const Divider(height: 24),
                  Text('Audio Pacing'.tr, style: styles.labelMedium),
                  Obx(
                    () => Row(
                      children: [
                        Icon(
                          Icons.speed_rounded,
                          size: 18,
                          color: colors.textMuted,
                        ),
                        Expanded(
                          child: Slider(
                            value: controller.audioPacing.value,
                            min: 0.75,
                            max: 1.5,
                            divisions: 6,
                            label:
                                '${controller.audioPacing.value.toStringAsFixed(2)}x',
                            onChanged: controller.setAudioPacing,
                          ),
                        ),
                        Text(
                          '${controller.audioPacing.value.toStringAsFixed(2)}x',
                          style: styles.labelMedium.copyWith(
                            color: colors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );

        final logout = TextButton(
          onPressed: controller.logout,
          child: Text(
            'Sign out'.tr,
            style: styles.labelLarge.copyWith(color: colors.danger),
          ),
        );

        if (isTablet) {
          return SingleChildScrollView(
            padding: padding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                header,
                const SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: personalInfo),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          audioSection,

                          const SizedBox(height: 16),
                          logout,
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }

        return ListView(
          padding: padding,
          children: [
            header,
            const SizedBox(height: 24),
            personalInfo,
            const SizedBox(height: 24),
            audioSection,
            const SizedBox(height: 16),
            logout,
            const SizedBox(height: 80),
          ],
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: colors.primarySoft,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: colors.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: styles.bodySmall.copyWith(color: colors.textMuted),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: styles.titleMedium.copyWith(color: valueColor),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsSwitch extends StatelessWidget {
  const _SettingsSwitch({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final styles = AppTextStyles.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: styles.titleMedium),
              const SizedBox(height: 4),
              Text(subtitle, style: styles.bodySmall),
            ],
          ),
        ),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }
}

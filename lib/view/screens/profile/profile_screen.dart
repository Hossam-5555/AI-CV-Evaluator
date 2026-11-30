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
import '../../widgets/section_header.dart';
import '../../widgets/state_views.dart';
import '../../widgets/status_chip.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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

class _ProfileBody extends GetView<ProfileController> {
  const _ProfileBody({required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    final localeController = Get.find<LocalController>();

    return ResponsiveBuilder(
      builder: (context, constraints, isTablet) {
        final padding = responsivePadding(constraints.maxWidth);

        final userCard = AppCard(
          child: Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: colors.primarySoft,
                child: Text(
                  profile.name
                      .split(' ')
                      .map((e) => e.isNotEmpty ? e[0] : '')
                      .take(2)
                      .join(),
                  style: styles.headlineMedium.copyWith(
                    color: colors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            profile.name,
                            style: styles.headlineMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusChip(
                          label: profile.tierBadge.tr,
                          tone: StatusChipTone.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(profile.title.tr, style: styles.bodyMedium),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.verified_rounded,
                          size: 16,
                          color: colors.success,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            overflow: TextOverflow.ellipsis,
                            'Verified Calibration · @count Benchmarks Logged'
                                .trParams({
                              'count': '${profile.benchmarksLogged}',
                            }),
                            style: styles.bodySmall.copyWith(
                              color: colors.success,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );

        final appearanceSection = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Appearance & Locale'.tr,
              style: styles.headlineSmall,
            ),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Language'.tr, style: styles.labelMedium),
                  const SizedBox(height: 4),
                  Text(
                    'App language and layout direction'.tr,
                    style: styles.bodySmall,
                  ),
                  const SizedBox(height: 10),
                  GetBuilder<LocalController>(
                    builder: (c) {
                      final current = c.language.languageCode;
                      return Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _ChoiceChip(
                            label: 'English'.tr,
                            selected: current == 'en',
                            onTap: () => c.changeLang('en'),
                          ),
                          _ChoiceChip(
                            label: 'العربية'.tr,
                            selected: current == 'ar',
                            onTap: () => c.changeLang('ar'),
                          ),
                        ],
                      );
                    },
                  ),
                  const Divider(height: 28),
                  Text('Theme'.tr, style: styles.labelMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Follow device, light, or dark'.tr,
                    style: styles.bodySmall,
                  ),
                  const SizedBox(height: 10),
                  Obx(() {
                    final selected = localeController.selectedTheme.value;
                    return Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final theme in const ['System', 'Light', 'Dark'])
                          _ChoiceChip(
                            label: theme.tr,
                            selected: selected == theme,
                            onTap: () => localeController.changeTheme(theme),
                          ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        );

        final audioSection = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AI Audio & Interview Voice'.tr,
              style: styles.headlineSmall,
            ),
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

        final rigorSection = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rigor & Benchmark Sensitivity'.tr,
              style: styles.headlineSmall,
            ),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                children: [
                  Obx(
                    () => _SettingsSwitch(
                      title: 'Staff+ Tier Grading'.tr,
                      subtitle:
                          'Score penalizes unmitigated distributed failure modes.'.tr,
                      value: controller.staffTierGrading.value,
                      onChanged: controller.setStaffTierGrading,
                    ),
                  ),
                  const Divider(height: 24),
                  Obx(
                    () => _SettingsSwitch(
                      title: 'Anonymize CV Metadata'.tr,
                      subtitle: 'Strip name and contact before analysis.'.tr,
                      value: controller.anonymizeCv.value,
                      onChanged: controller.setAnonymizeCv,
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
                SectionHeader(
                  title: 'Profile & Settings'.tr,
                  subtitle: 'Engineering calibration & AI audio'.tr,
                ),
                const SizedBox(height: 20),
                userCard,
                const SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          appearanceSection,
                          const SizedBox(height: 24),
                          audioSection,
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        children: [
                          rigorSection,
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
            SectionHeader(
              title: 'Profile & Settings'.tr,
              subtitle: 'Engineering calibration & AI audio'.tr,
            ),
            const SizedBox(height: 20),
            userCard,
            const SizedBox(height: 24),
            appearanceSection,
            const SizedBox(height: 24),
            audioSection,
            const SizedBox(height: 24),
            rigorSection,
            const SizedBox(height: 16),
            logout,
            const SizedBox(height: 80),
          ],
        );
      },
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  const _ChoiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.primarySoft : colors.cardElevated,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? colors.primary : colors.border,
          ),
        ),
        child: Text(
          label,
          style: styles.labelMedium.copyWith(
            color: selected ? colors.primary : colors.textSecondary,
          ),
        ),
      ),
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

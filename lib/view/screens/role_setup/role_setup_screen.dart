import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/role_setup_controller.dart';
import '../../../core/responsive/responsive_builder.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/role_requirements.dart';
import '../../widgets/app_card.dart';
import '../../widgets/primary_button.dart';

class RoleSetupScreen extends GetView<RoleSetupController> {
  const RoleSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ResponsiveBuilder(
          builder: (context, constraints, isTablet) {
            final padding = responsivePadding(constraints.maxWidth);

            return Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: responsiveMaxContentWidth(constraints.maxWidth),
                ),
                child: Padding(
                  padding: padding.copyWith(top: 12, bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _PageIntro(),
                      const SizedBox(height: 18),
                      Expanded(
                        child: isTablet
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Expanded(
                                    flex: 6,
                                    child: _JdInputSection(),
                                  ),
                                  const SizedBox(width: 18),
                                  Expanded(
                                    flex: 4,
                                    child: Column(
                                      children: const [
                                        Expanded(
                                          child: _SettingsAndSamplesPanel(),
                                        ),
                                        SizedBox(height: 14),
                                        _AnalyzeActionBar(),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: const [
                                  Expanded(child: _JdInputSection()),
                                  SizedBox(height: 12),
                                  _AnalyzeActionBar(),
                                ],
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PageIntro extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: colors.primarySoft,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            Icons.track_changes_rounded,
            color: colors.primary,
            size: 25,
          ),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Let’s find your next opportunity'.tr,
                style: styles.titleMedium.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 3),
              Text(
                'Add a job description and compare it with your CV.'.tr,
                style: styles.bodyMedium.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Main job-description editor.
class _JdInputSection extends GetView<RoleSetupController> {
  const _JdInputSection();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Job description'.tr,
                      style: styles.titleMedium.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Paste the role details below'.tr,
                      style: styles.labelMedium.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: colors.primarySoft,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.auto_awesome_rounded,
                      color: colors.primary,
                      size: 15,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'AI matching'.tr,
                      style: styles.labelSmall.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: controller.targetTitleCtrl,
            style: styles.bodyMedium,
            textInputAction: TextInputAction.next,
            decoration: _inputDecoration(
              context,
              hint: 'Job title (optional)'.tr,
              prefix: Icons.work_outline_rounded,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _EditorAction(
                icon: Icons.content_paste_rounded,
                label: 'Paste'.tr,
                onTap: controller.pasteFromClipboard,
                primary: true,
              ),
              const SizedBox(width: 8),
              _SampleJdMenu(),
              const Spacer(),
              Obx(() {
                if (controller.jobDescriptionText.value.isEmpty) {
                  return const SizedBox.shrink();
                }
                return TextButton.icon(
                  onPressed: controller.clearJobDescription,
                  icon: const Icon(Icons.delete_outline_rounded, size: 17),
                  label: Text('Clear'.tr),
                  style: TextButton.styleFrom(
                    foregroundColor: colors.textSecondary,
                    visualDensity: VisualDensity.compact,
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: TextField(
              controller: controller.jobDescriptionCtrl,
              onChanged: (value) => controller.jobDescriptionText.value = value,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              style: styles.bodyMedium.copyWith(height: 1.5),
              decoration: _inputDecoration(
                context,
                hint:
                    'Paste the job requirements, responsibilities, and required skills here...'
                        .tr,
                contentPadding: const EdgeInsets.all(16),
                alignLabelWithHint: true,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Obx(() {
            final length = controller.jobDescriptionText.value.trim().length;
            final ready = length >= 30;

            return Row(
              children: [
                Icon(
                  ready
                      ? Icons.check_circle_rounded
                      : Icons.info_outline_rounded,
                  size: 16,
                  color: ready ? colors.primary : colors.textSecondary,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    ready
                        ? 'Ready to compare with your CV'.tr
                        : 'Add at least 30 characters to continue'.tr,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: styles.labelSmall.copyWith(
                      color: ready ? colors.primary : colors.textSecondary,
                    ),
                  ),
                ),
                Text(
                  '$length ${'chars'.tr}',
                  style: styles.labelSmall.copyWith(
                    color: colors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context, {
    required String hint,
    IconData? prefix,
    EdgeInsetsGeometry? contentPadding,
    bool alignLabelWithHint = false,
  }) {
    final colors = AppColors.of(context);

    return InputDecoration(
      hintText: hint,
      prefixIcon: prefix == null ? null : Icon(prefix, size: 20),
      alignLabelWithHint: alignLabelWithHint,
      isDense: true,
      filled: true,
      fillColor: colors.cardElevated,
      contentPadding:
          contentPadding ??
          const EdgeInsetsDirectional.symmetric(horizontal: 14, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colors.primary, width: 1.5),
      ),
    );
  }
}

class _EditorAction extends StatelessWidget {
  const _EditorAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.primary = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return Material(
      color: primary ? colors.primarySoft : colors.cardElevated,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 17,
                color: primary ? colors.primary : colors.textSecondary,
              ),
              const SizedBox(width: 7),
              Text(
                label,
                style: styles.labelMedium.copyWith(
                  color: primary ? colors.primary : colors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SampleJdMenu extends GetView<RoleSetupController> {
  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return PopupMenuButton<String>(
      onSelected: controller.applySampleJd,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      itemBuilder: (context) => controller.sampleJobDescriptions.keys
          .map(
            (key) => PopupMenuItem<String>(
              value: key,
              child: Row(
                children: [
                  Icon(Icons.bolt_rounded, size: 17, color: colors.primary),
                  const SizedBox(width: 9),
                  Text(key.tr, style: styles.bodyMedium),
                ],
              ),
            ),
          )
          .toList(),
      child: Material(
        color: colors.cardElevated,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lightbulb_outline_rounded,
                size: 17,
                color: colors.textSecondary,
              ),
              const SizedBox(width: 7),
              Text(
                'Try sample'.tr,
                style: styles.labelMedium.copyWith(
                  color: colors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 3),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 17,
                color: colors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Tablet settings panel.
class _SettingsAndSamplesPanel extends GetView<RoleSetupController> {
  const _SettingsAndSamplesPanel();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Interview language'.tr,
            style: styles.titleMedium.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 5),
          Text(
            'Choose the language for your AI interview.'.tr,
            style: styles.bodyMedium.copyWith(color: colors.textSecondary),
          ),
          const SizedBox(height: 16),
          Obx(
            () => Column(
              children: InterviewLanguage.values.map((language) {
                final selected = controller.language.value == language;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 9),
                  child: Material(
                    color: selected ? colors.primarySoft : colors.cardElevated,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      onTap: () => controller.language.value = language,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: selected ? colors.primary : colors.border,
                            width: selected ? 1.4 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    language.label.tr,
                                    style: styles.bodyLarge.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    language.hint.tr,
                                    style: styles.labelMedium.copyWith(
                                      color: colors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              selected
                                  ? Icons.radio_button_checked_rounded
                                  : Icons.radio_button_off_rounded,
                              color: selected
                                  ? colors.primary
                                  : colors.textSecondary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),
          Divider(color: colors.border, height: 24),
          Text('How matching works'.tr),
          const SizedBox(height: 12),
          const _BulletTip(
            icon: Icons.manage_search_rounded,
            text:
                'Extracts required skills and experience from the job description.',
          ),
          const SizedBox(height: 12),
          const _BulletTip(
            icon: Icons.fact_check_outlined,
            text: 'Compares the requirements with your parsed CV profile.',
          ),
          const SizedBox(height: 12),
          const _BulletTip(
            icon: Icons.record_voice_over_rounded,
            text: 'Creates interview questions around your skill gaps.',
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: colors.primarySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.tips_and_updates_outlined,
                  color: colors.primary,
                  size: 19,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'Tip: Include responsibilities and required technologies for a more accurate match.'
                        .tr,
                    style: styles.labelMedium.copyWith(
                      color: colors.textSecondary,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BulletTip extends StatelessWidget {
  const _BulletTip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: colors.primarySoft,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(icon, size: 17, color: colors.primary),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              text.tr,
              style: styles.bodyMedium.copyWith(
                color: colors.textSecondary,
                height: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AnalyzeActionBar extends GetView<RoleSetupController> {
  const _AnalyzeActionBar();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Obx(() {
      final loading = controller.isAnalyzing.value;
      final hasText = controller.jobDescriptionText.value.trim().length >= 30;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PrimaryButton(
            label: loading
                ? 'Analyzing Requirements...'.tr
                : 'Compare with My CV'.tr,
            onPressed: (loading || !hasText)
                ? null
                : controller.submitJobDescriptionForMatch,
          ),
          if (!hasText && !loading) ...[
            const SizedBox(height: 7),
            Text(
              'Enter the job description to enable matching.'.tr,
              textAlign: TextAlign.center,
              style: AppTextStyles.of(
                context,
              ).labelSmall.copyWith(color: colors.textSecondary),
            ),
          ],
        ],
      );
    });
  }
}

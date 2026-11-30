import 'package:final1/view/widgets/app_circelicon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/gap_analysis_controller.dart';
import '../../../core/responsive/responsive_builder.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/skill_gap.dart';
import '../../widgets/app_card.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/skill_tile.dart';
import '../../widgets/state_views.dart';
import '../../widgets/status_chip.dart';

class GapAnalysisScreen extends GetView<GapAnalysisController> {
  const GapAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CV Gap Analysis'.tr),
        leadingWidth: 64,
        leading: Center(
          child: AppCircleIcon(
            size: 42,
            iconSize: 19,
            icon: Icons.arrow_back_ios_new_rounded,
            matchTextDirection: true,
            onTap: () => Get.back(),
            tooltip: 'Back'.tr,
          ),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          final s = controller.state.value;
          if (s.isLoading) return const LoadingStateView();
          if (s.isError) {
            return ErrorStateView(message: s.message!, onRetry: controller.load);
          }
          if (s.isEmpty) {
            return EmptyStateView(
              title: s.message ?? 'No skills'.tr,
              onAction: controller.load,
              actionLabel: 'Retry'.tr,
            );
          }
          return _GapBody(summary: s.data!);
        }),
      ),
    );
  }
}

class _GapBody extends GetView<GapAnalysisController> {
  const _GapBody({required this.summary});

  final GapAnalysisSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    return ResponsiveBuilder(
      builder: (context, constraints, isTablet) {
        final padding = responsivePadding(constraints.maxWidth);

        final header = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${summary.company.tr} — ${summary.roleTitle.tr}',
              style: styles.bodyMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '@percent% Rubric Alignment'.trParams({
                          'percent': '${summary.alignmentPercent.round()}',
                        }),
                        style: styles.headlineMedium.copyWith(
                          color: colors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: summary.alignmentPercent / 100,
                      minHeight: 8,
                      backgroundColor: colors.progressTrack,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      StatusChip(
                        label: '@count Matched'.trParams({
                          'count': '${summary.matchedCount}',
                        }),
                        tone: StatusChipTone.success,
                      ),
                      StatusChip(
                        label: '@count Partial'.trParams({
                          'count': '${summary.partialCount}',
                        }),
                        tone: StatusChipTone.warning,
                      ),
                      StatusChip(
                        label: '@count Gaps'.trParams({
                          'count': '${summary.gapCount}',
                        }),
                        tone: StatusChipTone.danger,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Obx(() => _FilterRow(
                  summary: summary,
                  selected: controller.filter.value,
                  onSelect: controller.setFilter,
                )),
          ],
        );

        final list = Obx(() {
          final skills = controller.filteredSkills(summary);
          if (skills.isEmpty) {
            return Padding(
              padding: const EdgeInsetsDirectional.symmetric(vertical: 32),
              child: EmptyStateView(title: 'No skills in this filter'.tr),
            );
          }
          return Column(
            children: skills
                .map(
                  (skill) => Padding(
                    padding: const EdgeInsetsDirectional.only(bottom: 10),
                    child: SkillTile(
                      skill: skill,
                      selected: controller.selectedSkillId.value == skill.id,
                      onTap: () => controller.selectSkill(skill.id),
                    ),
                  ),
                )
                .toList(),
          );
        });

        final cta = PrimaryButton(
          label: 'Launch AI Simulation (5 Questions)'.tr,
          onPressed: controller.launchSimulation,
        );

        if (isTablet) {
          return Padding(
            padding: padding,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: ListView(
                    children: [
                      header,
                      const SizedBox(height: 16),
                      Text('Extracted Competencies'.tr, style: styles.headlineSmall),
                      const SizedBox(height: 12),
                      list,
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      Expanded(
                        child: Obx(() {
                          final skill = controller.selectedSkill(summary);
                          if (skill == null) {
                            return EmptyStateView(
                              title: 'Select a competency'.tr,
                            );
                          }
                          return AppCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(skill.title.tr, style: styles.headlineMedium),
                                const SizedBox(height: 10),
                                StatusChip.fromSkillStatus(
                                  skill.status,
                                  skill.statusLabel.tr,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  (skill.summary ?? 'No additional detail.').tr,
                                  style: styles.bodyLarge,
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 16),
                      cta,
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView(
                padding: padding,
                children: [
                  header,
                  const SizedBox(height: 16),
                  Text('Extracted Competencies'.tr, style: styles.headlineSmall),
                  const SizedBox(height: 12),
                  list,
                  const SizedBox(height: 16),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                padding.start,
                0,
                padding.end,
                12,
              ),
              child: cta,
            ),
          ],
        );
      },
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.summary,
    required this.selected,
    required this.onSelect,
  });

  final GapAnalysisSummary summary;
  final GapFilter selected;
  final ValueChanged<GapFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    final chips = [
      (
        GapFilter.all,
        'All (@count)'.trParams({'count': '${summary.totalCount}'}),
      ),
      (
        GapFilter.matched,
        'Matched (@count)'.trParams({'count': '${summary.matchedCount}'}),
      ),
      (
        GapFilter.partial,
        'Partial (@count)'.trParams({'count': '${summary.partialCount}'}),
      ),
      (
        GapFilter.missing,
        'Missing Gap (@count)'.trParams({'count': '${summary.gapCount}'}),
      ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: chips.map((c) {
          final isSelected = selected == c.$1;
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: FilterChip(
              selected: isSelected,
              label: Text(c.$2),
              onSelected: (_) => onSelect(c.$1),
              selectedColor: colors.primarySoft,
              checkmarkColor: colors.primary,
              labelStyle: styles.labelMedium.copyWith(
                color: isSelected ? colors.primary : colors.textSecondary,
              ),
              side: BorderSide(
                color: isSelected ? colors.primary : colors.border,
              ),
              backgroundColor: colors.cardElevated,
            ),
          );
        }).toList(),
      ),
    );
  }
}

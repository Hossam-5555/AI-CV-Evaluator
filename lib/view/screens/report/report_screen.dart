import 'package:final1/view/widgets/app_circelicon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/report_controller.dart';
import '../../../core/responsive/responsive_builder.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/readiness_report.dart';
import '../../widgets/app_card.dart';
import '../../widgets/score_ring.dart';
import '../../widgets/skill_tile.dart';
import '../../widgets/state_views.dart';
import '../../widgets/status_chip.dart';

class ReportScreen extends GetView<ReportController> {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
        title: Obx(() {
          final r = controller.state.value.data;

          if (r == null) {
            return Text('Readiness Report'.tr);
          }

          return Text(
            '${r.company.tr} — ${r.roleTitle.tr}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          );
        }),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: AppCircleIcon(
              size: 42,
              iconSize: 19,
              icon: Icons.share_outlined,
              onTap: controller.share,
              tooltip: 'Share'.tr,
            ),
          ),
        ],
      ),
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
          if (s.isEmpty || s.data == null) {
            return EmptyStateView(title: 'No report available'.tr);
          }
          return _ReportBody(report: s.data!);
        }),
      ),
    );
  }
}

class _ReportBody extends GetView<ReportController> {
  const _ReportBody({required this.report});

  final ReadinessReport report;

  Color _barColor(BuildContext context, String key) {
    final colors = AppColors.of(context);
    return switch (key) {
      'purple' => colors.purple,
      'success' => colors.success,
      _ => colors.primary,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    return ResponsiveBuilder(
      builder: (context, constraints, isTablet) {
        final padding = responsivePadding(constraints.maxWidth);

        final overall = AppCard(
          child: Row(
            children: [
              ScoreRing(
                percent: report.overallPercent,
                size: isTablet ? 130 : 110,
                label: report.benchmarkLabel.tr,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Overall Readiness'.tr, style: styles.labelMedium),
                    const SizedBox(height: 6),
                    Text(
                      '@percent% Index'.trParams({
                        'percent': '${report.overallPercent.round()}',
                      }),
                      style: styles.displayMedium.copyWith(
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    StatusChip(
                      label: 'Confidence: High (@label)'.trParams({
                        'label': report.confidenceLabel.tr,
                      }),
                      tone: StatusChipTone.success,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );

        final rubric = AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Competency Rubric Matrix'.tr,
                style: styles.headlineSmall,
              ),
              const SizedBox(height: 16),
              ...report.rubricBars.map((bar) {
                final color = _barColor(context, bar.colorKey);
                return Padding(
                  padding: const EdgeInsetsDirectional.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              bar.label.tr,
                              style: styles.titleMedium,
                            ),
                          ),
                          Text(
                            '${bar.value.round()}%',
                            style: styles.labelLarge.copyWith(
                              color: color,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: bar.value / 100,
                          minHeight: 8,
                          backgroundColor: colors.progressTrack,
                          color: color,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(bar.summary.tr, style: styles.bodySmall),
                    ],
                  ),
                );
              }),
            ],
          ),
        );

        final evidence = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Evidence Verification Audit'.tr,
              style: styles.headlineSmall,
            ),
            const SizedBox(height: 12),
            ...report.evidenceItems.map(
              (item) => Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10),
                child: Obx(
                  () => SkillTile(
                    skill: item,
                    selected: controller.selectedEvidenceId.value == item.id,
                    onTap: () => controller.selectEvidence(item.id),
                  ),
                ),
              ),
            ),
          ],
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
                    children: [overall, const SizedBox(height: 16), rubric],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(flex: 4, child: ListView(children: [evidence])),
              ],
            ),
          );
        }

        return ListView(
          padding: padding,
          children: [
            overall,
            const SizedBox(height: 16),
            rubric,
            const SizedBox(height: 20),
            evidence,
            const SizedBox(height: 24),
          ],
        );
      },
    );
  }
}

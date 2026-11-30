import 'package:final1/view/widgets/app_circelicon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/interview_controller.dart';
import '../../../core/responsive/responsive_builder.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../widgets/app_card.dart';
import '../../widgets/audio_waveform.dart';
import '../../widgets/option_card.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/state_views.dart';

class InterviewScreen extends GetView<InterviewController> {
  const InterviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('AI Technical Simulation'.tr),
        leadingWidth: 64,
        leading: Center(
          child: AppCircleIcon(
            size: 42,
            iconSize: 19,
            icon: Icons.close_rounded,
            onTap: () {
              controller.closeInterview();
            },
            tooltip: 'Back'.tr,
          ),
        ),
        actions: [
          Obx(
            () => IconButton(
              icon: Icon(
                controller.isPlaying.value
                    ? Icons.volume_up_rounded
                    : Icons.volume_off_outlined,
                color: colors.primary,
              ),
              // TODO: Real TTS wiring with flutter_tts
              onPressed: controller.togglePlayback,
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
          if (s.isEmpty) {
            return EmptyStateView(title: s.message ?? 'No questions'.tr);
          }
          return const _InterviewBody();
        }),
      ),
    );
  }
}

class _InterviewBody extends GetView<InterviewController> {
  const _InterviewBody();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    return ResponsiveBuilder(
      builder: (context, constraints, isTablet) {
        final padding = responsivePadding(constraints.maxWidth);

        return Obx(() {
          final q = controller.currentQuestion;
          if (q == null) {
            return EmptyStateView(title: 'No question'.tr);
          }

          final progressHeader = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Question @n of @total'.trParams({
                      'n': '${q.index}',
                      'total': '${q.total}',
                    }).toUpperCase(),
                    style: styles.labelSmall.copyWith(
                      color: colors.primary,
                      letterSpacing: 1,
                    ),
                  ),
                  const Spacer(),
                  Text(q.category.tr, style: styles.labelMedium),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: controller.progress,
                  minHeight: 6,
                  backgroundColor: colors.progressTrack,
                  color: colors.primary,
                ),
              ),
            ],
          );

          final evaluator = AppCard(
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: colors.primarySoft,
                      child: Icon(
                        Icons.smart_toy_rounded,
                        color: colors.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Lead Evaluator'.tr,
                            style: styles.titleMedium,
                          ),
                          Text(
                            controller.isPlaying.value
                                ? 'Speaking Question @n'.trParams({
                                    'n': '${q.index}',
                                  })
                                : 'Ready'.tr,
                            style: styles.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: controller.togglePlayback,
                      icon: Icon(
                        controller.isPlaying.value
                            ? Icons.pause_circle_filled_rounded
                            : Icons.play_circle_filled_rounded,
                        color: colors.primary,
                        size: 32,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                AudioWaveform(isPlaying: controller.isPlaying.value),
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    '@elapsed / @total'.trParams({
                      'elapsed': '00:14',
                      'total': '00:${q.audioDurationSeconds}',
                    }),
                    style: styles.caption,
                  ),
                ),
              ],
            ),
          );

          final prompt = Text(q.prompt.tr, style: styles.headlineSmall);

          final options = Column(
            children: q.options
                .map(
                  (opt) => Padding(
                    padding: const EdgeInsetsDirectional.only(bottom: 10),
                    child: OptionCard(
                      option: opt,
                      selected: controller.selectedOptionId.value == opt.id,
                      onTap: () => controller.selectOption(opt.id),
                    ),
                  ),
                )
                .toList(),
          );

          final nextBtn = PrimaryButton(
            label: q.index >= q.total
                ? 'Finish & View Report'.tr
                : 'Next Question'.tr,
            onPressed: controller.selectedOptionId.value == null
                ? null
                : controller.next,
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
                        progressHeader,
                        const SizedBox(height: 16),
                        evaluator,
                        const SizedBox(height: 20),
                        prompt,
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 5,
                    child: Column(
                      children: [
                        Expanded(child: ListView(children: [options])),
                        nextBtn,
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
                    progressHeader,
                    const SizedBox(height: 16),
                    evaluator,
                    const SizedBox(height: 20),
                    prompt,
                    const SizedBox(height: 16),
                    options,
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
                child: nextBtn,
              ),
            ],
          );
        });
      },
    );
  }
}

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/history_controller.dart';
import '../../../core/responsive/responsive_builder.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/history_trend.dart';
import '../../../data/repositories/history_repository.dart';
import '../../widgets/app_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/simulation_tile.dart';
import '../../widgets/state_views.dart';
import '../../widgets/status_chip.dart';

class HistoryScreen extends GetView<HistoryController> {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          final s = controller.state.value;
          if (s.isLoading) return const LoadingStateView();
          if (s.isError) {
            return ErrorStateView(message: s.message!, onRetry: controller.load);
          }
          if (s.isEmpty) {
            return EmptyStateView(
              title: 'No history yet'.tr,
              subtitle: s.message,
              actionLabel: 'Refresh'.tr,
              onAction: controller.load,
            );
          }
          return _HistoryBody(data: s.data!);
        }),
      ),
    );
  }
}

class _HistoryBody extends GetView<HistoryController> {
  const _HistoryBody({required this.data});

  final HistoryBundle data;

  @override
  Widget build(BuildContext context) {
    final styles = AppTextStyles.of(context);
    return ResponsiveBuilder(
      builder: (context, constraints, isTablet) {
        final padding = responsivePadding(constraints.maxWidth);

        final header = SectionHeader(
          title: 'Assessment History'.tr,
          subtitle: 'Longitudinal Technical Readiness'.tr,
        );

        final trendCard = _TrendCard(trend: data.trend);

        final list = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Completed Simulations'.tr, style: styles.headlineSmall),
                const SizedBox(width: 8),
                StatusChip(
                  label: '${data.simulations.length}',
                  tone: StatusChipTone.neutral,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...data.simulations.map(
              (sim) => Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 10),
                child: SimulationTile(
                  simulation: sim,
                  onTap: () => controller.openReport(sim.id),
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
                    children: [
                      header,
                      const SizedBox(height: 20),
                      trendCard,
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 5,
                  child: ListView(children: [list]),
                ),
              ],
            ),
          );
        }

        return ListView(
          padding: padding,
          children: [
            header,
            const SizedBox(height: 20),
            trendCard,
            const SizedBox(height: 24),
            list,
            const SizedBox(height: 80),
          ],
        );
      },
    );
  }
}

class _TrendCard extends StatelessWidget {
  const _TrendCard({required this.trend});

  final HistoryTrend trend;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final spots = trend.points
        .map((p) => FlSpot(p.day.toDouble(), p.score))
        .toList();
    if (isRtl && spots.isNotEmpty) {
      final maxX = spots.map((s) => s.x).reduce((a, b) => a > b ? a : b);
      final minX = spots.map((s) => s.x).reduce((a, b) => a < b ? a : b);
      for (var i = 0; i < spots.length; i++) {
        spots[i] = FlSpot(maxX + minX - spots[i].x, spots[i].y);
      }
      spots.sort((a, b) => a.x.compareTo(b.x));
    }

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '30-DAY READINESS TREND'.tr,
                style: styles.labelSmall.copyWith(
                  letterSpacing: 0.8,
                ),
              ),
              const Spacer(),
              StatusChip(
                label: '+${trend.deltaPercent.toStringAsFixed(1)}%',
                tone: StatusChipTone.success,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '@score% latest score'.trParams({
              'score': '${trend.latestScore.round()}',
            }),
            style: styles.headlineLarge.copyWith(color: colors.primary),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: LineChart(
              LineChartData(
                minY: 60,
                maxY: 100,
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: const FlTitlesData(show: false),
                lineTouchData: const LineTouchData(enabled: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: colors.primary,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          colors.primary.withValues(alpha: 0.35),
                          colors.primary.withValues(alpha: 0.0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _TrendStat(
                  value: '${trend.totalSessions}',
                  label: 'Total Sessions'.tr,
                ),
              ),
              Expanded(
                child: _TrendStat(
                  value: '${trend.historicalAvg.round()}%',
                  label: 'Historical Avg'.tr,
                ),
              ),
              Expanded(
                child: _TrendStat(
                  value: trend.benchmarkTier.split(' / ').first,
                  label: 'Benchmark Tier'.tr,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrendStat extends StatelessWidget {
  const _TrendStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final styles = AppTextStyles.of(context);
    return Column(
      children: [
        Text(value, style: styles.titleMedium, textAlign: TextAlign.center),
        const SizedBox(height: 2),
        Text(
          label,
          style: styles.caption,
          textAlign: TextAlign.center,
          maxLines: 2,
        ),
      ],
    );
  }
}

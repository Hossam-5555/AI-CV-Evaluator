import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/models/simulation_result.dart';
import 'app_card.dart';
import 'status_chip.dart';

class SimulationTile extends StatelessWidget {
  const SimulationTile({
    super.key,
    required this.simulation,
    this.onTap,
    this.showMetrics = true,
  });

  final SimulationResult simulation;
  final VoidCallback? onTap;
  final bool showMetrics;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.cardElevated,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.border),
            ),
            child: Text(
              simulation.companyInitial ?? simulation.company[0],
              style: styles.titleLarge.copyWith(color: colors.primary),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        simulation.roleTitle.tr,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: styles.titleMedium,
                      ),
                    ),
                    StatusChip(
                      label: simulation.statusLabel.tr,
                      tone: StatusChipTone.primary,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${simulation.company} • ${simulation.dateLabel}',
                  style: styles.bodySmall,
                ),
                if (showMetrics) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Arch: @arch%  Conc: @conc%  Rel: @rel%'.trParams({
                      'arch': '${simulation.architecture.round()}',
                      'conc': '${simulation.concurrency.round()}',
                      'rel': '${simulation.reliability.round()}',
                    }),
                    style: styles.caption.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: colors.textMuted,
            textDirection: TextDirection.ltr,
          ),
        ],
      ),
    );
  }
}

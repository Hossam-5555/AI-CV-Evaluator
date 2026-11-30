import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'app_card.dart';

class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.label,
    required this.value,
    this.delta,
  });

  final String label;
  final double value;
  final double? delta;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    final positive = (delta ?? 0) >= 0;
    return AppCard(
      padding: const EdgeInsetsDirectional.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: styles.caption,
          ),
          const SizedBox(height: 6),
          Text(
            '${value.round()}%',
            style: styles.headlineMedium.copyWith(
              color: colors.primary,
            ),
          ),
          if (delta != null) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  positive ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                  size: 12,
                  color: positive ? colors.success : colors.danger,
                ),
                const SizedBox(width: 2),
                Text(
                  '${positive ? '+' : ''}${delta!.round()}%',
                  style: styles.labelSmall.copyWith(
                    color: positive ? colors.success : colors.danger,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

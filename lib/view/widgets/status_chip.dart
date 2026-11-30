import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/models/skill_gap.dart';

enum StatusChipTone { success, warning, danger, info, primary, neutral }

class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    this.tone = StatusChipTone.primary,
    this.icon,
  });

  factory StatusChip.fromSkillStatus(SkillStatus status, String label) {
    return StatusChip(
      label: label,
      tone: switch (status) {
        SkillStatus.matched => StatusChipTone.success,
        SkillStatus.partial => StatusChipTone.warning,
        SkillStatus.missing => StatusChipTone.danger,
      },
    );
  }

  final String label;
  final StatusChipTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    final (bg, fg) = switch (tone) {
      StatusChipTone.success => (colors.successSoft, colors.success),
      StatusChipTone.warning => (colors.warningSoft, colors.warning),
      StatusChipTone.danger => (colors.dangerSoft, colors.danger),
      StatusChipTone.info => (colors.infoSoft, colors.info),
      StatusChipTone.primary => (colors.primarySoft, colors.primary),
      StatusChipTone.neutral => (colors.cardElevated, colors.textSecondary),
    };

    return Container(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: fg.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: styles.labelSmall.copyWith(color: fg, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

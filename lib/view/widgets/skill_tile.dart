import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/models/skill_gap.dart';
import 'app_card.dart';
import 'status_chip.dart';

class SkillTile extends StatelessWidget {
  const SkillTile({
    super.key,
    required this.skill,
    this.selected = false,
    this.onTap,
  });

  final SkillGap skill;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    final (icon, color) = switch (skill.status) {
      SkillStatus.matched => (Icons.check_circle_rounded, colors.success),
      SkillStatus.partial => (Icons.timelapse_rounded, colors.warning),
      SkillStatus.missing => (Icons.error_outline_rounded, colors.danger),
    };

    return AppCard(
      onTap: onTap,
      borderColor: selected ? colors.primary : null,
      backgroundColor: selected ? colors.primarySoft : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(skill.title.tr, style: styles.titleMedium),
                if (skill.summary != null) ...[
                  const SizedBox(height: 4),
                  Text(skill.summary!.tr, style: styles.bodySmall),
                ],
                const SizedBox(height: 8),
                StatusChip.fromSkillStatus(skill.status, skill.statusLabel.tr),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

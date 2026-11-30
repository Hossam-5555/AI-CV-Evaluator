import 'package:flutter/material.dart';

class AppCircleIcon extends StatelessWidget {
  const AppCircleIcon({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 46,
    this.iconSize = 22,
    this.backgroundColor,
    this.iconColor,
    this.borderColor,
    this.tooltip,
    this.matchTextDirection = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final double iconSize;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? borderColor;
  final String? tooltip;
  final bool matchTextDirection;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Tooltip(
      message: tooltip ?? '',
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Ink(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  backgroundColor ??
                  colors.surfaceContainerHighest.withAlpha(180),
              border: Border.all(
                color: borderColor ?? colors.outlineVariant.withAlpha(100),
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(
                icon,
                size: iconSize,
                color: iconColor ?? colors.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

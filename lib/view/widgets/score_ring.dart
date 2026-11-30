import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class ScoreRing extends StatelessWidget {
  const ScoreRing({
    super.key,
    required this.percent,
    this.size = 140,
    this.strokeWidth = 10,
    this.label,
    this.sublabel,
    this.progressColor,
  });

  final double percent;
  final double size;
  final double strokeWidth;
  final String? label;
  final String? sublabel;
  final Color? progressColor;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final styles = AppTextStyles.of(context);
    final color = progressColor ?? colors.primary;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(
          progress: (percent / 100).clamp(0.0, 1.0),
          strokeWidth: strokeWidth,
          progressColor: color,
          trackColor: colors.navBar,
          clockwise: !isRtl,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${percent.round()}%',
                style: styles.scoreHuge.copyWith(
                  fontSize: size * 0.25,
                  color: color,
                ),
              ),
              // if (label != null)
              //   // Padding(
              //   //   padding: const EdgeInsetsDirectional.only(top: 4),
              //   //   child: Text(
              //   //     label!,
              //   //     textAlign: TextAlign.center,
              //   //     style: styles.labelMedium.copyWith(
              //   //       color: Colors.black,
              //   //       fontSize: size * 0.08,
              //   //     ),
              //   //   ),
              //   // ),
              // if (sublabel != null)
              //   Text(
              //     sublabel!,
              //     textAlign: TextAlign.center,
              //     style: styles.caption.copyWith(fontSize: size * 0.07),
              //   ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.progressColor,
    required this.trackColor,
    required this.clockwise,
  });

  final double progress;
  final double strokeWidth;
  final Color progressColor;
  final Color trackColor;
  final bool clockwise;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final track = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, track);
    final sweep = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      clockwise ? sweep : -sweep,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.clockwise != clockwise;
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Central typography — Poppins (EN) / Cairo (AR) via ThemeExtension.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({
    required this.displayLarge,
    required this.displayMedium,
    required this.headlineLarge,
    required this.headlineMedium,
    required this.headlineSmall,
    required this.titleLarge,
    required this.titleMedium,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySmall,
    required this.labelLarge,
    required this.labelMedium,
    required this.labelSmall,
    required this.scoreHuge,
    required this.button,
    required this.caption,
  });

  final TextStyle displayLarge;
  final TextStyle displayMedium;
  final TextStyle headlineLarge;
  final TextStyle headlineMedium;
  final TextStyle headlineSmall;
  final TextStyle titleLarge;
  final TextStyle titleMedium;
  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle bodySmall;
  final TextStyle labelLarge;
  final TextStyle labelMedium;
  final TextStyle labelSmall;
  final TextStyle scoreHuge;
  final TextStyle button;
  final TextStyle caption;

  static AppTextStyles of(BuildContext context) {
    final ext = Theme.of(context).extension<AppTextStyles>();
    assert(ext != null, 'AppTextStyles ThemeExtension is not registered');
    return ext!;
  }

  static AppTextStyles build(AppColors colors, {required bool arabic}) {
    TextStyle base({
      required double size,
      required FontWeight weight,
      required Color color,
      double? height,
      double? letterSpacing,
    }) {
      final style = TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
      return arabic ? GoogleFonts.cairo(textStyle: style) : GoogleFonts.poppins(textStyle: style);
    }

    return AppTextStyles(
      displayLarge: base(
        size: 36,
        weight: FontWeight.w700,
        color: colors.textPrimary,
        height: 1.15,
        letterSpacing: -0.5,
      ),
      displayMedium: base(
        size: 28,
        weight: FontWeight.w700,
        color: colors.textPrimary,
        height: 1.2,
        letterSpacing: -0.3,
      ),
      headlineLarge: base(
        size: 22,
        weight: FontWeight.w700,
        color: colors.textPrimary,
        height: 1.25,
      ),
      headlineMedium: base(
        size: 18,
        weight: FontWeight.w600,
        color: colors.textPrimary,
        height: 1.3,
      ),
      headlineSmall: base(
        size: 16,
        weight: FontWeight.w600,
        color: colors.textPrimary,
        height: 1.35,
      ),
      titleLarge: base(
        size: 16,
        weight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      titleMedium: base(
        size: 14,
        weight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      bodyLarge: base(
        size: 15,
        weight: FontWeight.w400,
        color: colors.textPrimary,
        height: 1.45,
      ),
      bodyMedium: base(
        size: 14,
        weight: FontWeight.w400,
        color: colors.textSecondary,
        height: 1.4,
      ),
      bodySmall: base(
        size: 12,
        weight: FontWeight.w400,
        color: colors.textMuted,
        height: 1.35,
      ),
      labelLarge: base(
        size: 13,
        weight: FontWeight.w600,
        color: colors.textPrimary,
        letterSpacing: 0.2,
      ),
      labelMedium: base(
        size: 12,
        weight: FontWeight.w500,
        color: colors.textSecondary,
        letterSpacing: 0.3,
      ),
      labelSmall: base(
        size: 10,
        weight: FontWeight.w600,
        color: colors.textMuted,
        letterSpacing: 0.6,
      ),
      scoreHuge: base(
        size: 42,
        weight: FontWeight.w700,
        color: colors.primary,
        height: 1,
      ),
      button: base(
        size: 15,
        weight: FontWeight.w600,
        color: colors.textOnPrimary,
        letterSpacing: 0.2,
      ),
      caption: base(
        size: 11,
        weight: FontWeight.w500,
        color: colors.textMuted,
        letterSpacing: 0.4,
      ),
    );
  }

  @override
  AppTextStyles copyWith({
    TextStyle? displayLarge,
    TextStyle? displayMedium,
    TextStyle? headlineLarge,
    TextStyle? headlineMedium,
    TextStyle? headlineSmall,
    TextStyle? titleLarge,
    TextStyle? titleMedium,
    TextStyle? bodyLarge,
    TextStyle? bodyMedium,
    TextStyle? bodySmall,
    TextStyle? labelLarge,
    TextStyle? labelMedium,
    TextStyle? labelSmall,
    TextStyle? scoreHuge,
    TextStyle? button,
    TextStyle? caption,
  }) {
    return AppTextStyles(
      displayLarge: displayLarge ?? this.displayLarge,
      displayMedium: displayMedium ?? this.displayMedium,
      headlineLarge: headlineLarge ?? this.headlineLarge,
      headlineMedium: headlineMedium ?? this.headlineMedium,
      headlineSmall: headlineSmall ?? this.headlineSmall,
      titleLarge: titleLarge ?? this.titleLarge,
      titleMedium: titleMedium ?? this.titleMedium,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodySmall: bodySmall ?? this.bodySmall,
      labelLarge: labelLarge ?? this.labelLarge,
      labelMedium: labelMedium ?? this.labelMedium,
      labelSmall: labelSmall ?? this.labelSmall,
      scoreHuge: scoreHuge ?? this.scoreHuge,
      button: button ?? this.button,
      caption: caption ?? this.caption,
    );
  }

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    if (other is! AppTextStyles) return this;
    return AppTextStyles(
      displayLarge: TextStyle.lerp(displayLarge, other.displayLarge, t)!,
      displayMedium: TextStyle.lerp(displayMedium, other.displayMedium, t)!,
      headlineLarge: TextStyle.lerp(headlineLarge, other.headlineLarge, t)!,
      headlineMedium: TextStyle.lerp(headlineMedium, other.headlineMedium, t)!,
      headlineSmall: TextStyle.lerp(headlineSmall, other.headlineSmall, t)!,
      titleLarge: TextStyle.lerp(titleLarge, other.titleLarge, t)!,
      titleMedium: TextStyle.lerp(titleMedium, other.titleMedium, t)!,
      bodyLarge: TextStyle.lerp(bodyLarge, other.bodyLarge, t)!,
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      labelLarge: TextStyle.lerp(labelLarge, other.labelLarge, t)!,
      labelMedium: TextStyle.lerp(labelMedium, other.labelMedium, t)!,
      labelSmall: TextStyle.lerp(labelSmall, other.labelSmall, t)!,
      scoreHuge: TextStyle.lerp(scoreHuge, other.scoreHuge, t)!,
      button: TextStyle.lerp(button, other.button, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
    );
  }
}

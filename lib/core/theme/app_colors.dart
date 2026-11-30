import 'package:flutter/material.dart';

/// HireSense palette via ThemeExtension — dark = current design, light = matching surfaces.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.surface,
    required this.card,
    required this.cardElevated,
    required this.border,
    required this.borderSubtle,
    required this.primary,
    required this.primaryDim,
    required this.primaryGlow,
    required this.primarySoft,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textOnPrimary,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.danger,
    required this.dangerSoft,
    required this.info,
    required this.infoSoft,
    required this.purple,
    required this.purpleSoft,
    required this.navBar,
    required this.navInactive,
    required this.divider,
    required this.shimmer,
    required this.waveform,
    required this.progressTrack,
    required this.shadow,
    required this.primaryGradient,
    required this.cardGradient,
  });

  final Color background;
  final Color surface;
  final Color card;
  final Color cardElevated;
  final Color border;
  final Color borderSubtle;
  final Color primary;
  final Color primaryDim;
  final Color primaryGlow;
  final Color primarySoft;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textOnPrimary;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color danger;
  final Color dangerSoft;
  final Color info;
  final Color infoSoft;
  final Color purple;
  final Color purpleSoft;
  final Color navBar;
  final Color navInactive;
  final Color divider;
  final Color shimmer;
  final Color waveform;
  final Color progressTrack;
  final Color shadow;
  final LinearGradient primaryGradient;
  final LinearGradient cardGradient;

  static AppColors of(BuildContext context) {
    final ext = Theme.of(context).extension<AppColors>();
    assert(ext != null, 'AppColors ThemeExtension is not registered');
    return ext!;
  }

  static const dark = AppColors(
    background: Color(0xFF0B1020),
    surface: Color(0xFF11182A),
    card: Color(0xFF151E32),
    cardElevated: Color(0xFF1C2940),
    border: Color(0xFF2B3952),
    borderSubtle: Color(0xFF202D43),
    primary: Color(0xFF8B7CFF),
    primaryDim: Color(0xFF7061E8),
    primaryGlow: Color(0x338B7CFF),
    primarySoft: Color(0x1F8B7CFF),
    textPrimary: Color(0xFFF4F6FC),
    textSecondary: Color(0xFFA5B0C5),
    textMuted: Color(0xFF71809A),
    textOnPrimary: Color(0xFF0B1020),
    success: Color(0xFF36C99A),
    successSoft: Color(0x1F36C99A),
    warning: Color(0xFFF4B860),
    warningSoft: Color(0x1FF4B860),
    danger: Color(0xFFFF6B78),
    dangerSoft: Color(0x1FFF6B78),
    info: Color(0xFF65A9FF),
    infoSoft: Color(0x1F65A9FF),
    purple: Color(0xFFB39AFF),
    purpleSoft: Color(0x1FB39AFF),
    navBar: Color(0xF211182A),
    navInactive: Color(0xFF71809A),
    divider: Color(0xFF202D43),
    shimmer: Color(0xFF202D43),
    waveform: Color(0xFF9B8CFF),
    progressTrack: Color(0xFF26344C),
    shadow: Color(0x70000000),
    primaryGradient: LinearGradient(
      begin: AlignmentDirectional.centerStart,
      end: AlignmentDirectional.centerEnd,
      colors: [Color(0xFF9B8CFF), Color(0xFF6D63E8)],
    ),
    cardGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF1B2740), Color(0xFF11182A)],
    ),
  );

  static const light = AppColors(
    background: Color(0xFFF5F6FB),
    surface: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    cardElevated: Color(0xFFF0F1F8),
    border: Color(0xFFDDE1EC),
    borderSubtle: Color(0xFFE9EBF3),
    primary: Color(0xFF6558D9),
    primaryDim: Color(0xFF5145C2),
    primaryGlow: Color(0x296558D9),
    primarySoft: Color(0x146558D9),
    textPrimary: Color(0xFF171B2C),
    textSecondary: Color(0xFF596176),
    textMuted: Color(0xFF9299AA),
    textOnPrimary: Color(0xFFFFFFFF),
    success: Color(0xFF138A68),
    successSoft: Color(0x14138A68),
    warning: Color(0xFFB97719),
    warningSoft: Color(0x14B97719),
    danger: Color(0xFFD64555),
    dangerSoft: Color(0x14D64555),
    info: Color(0xFF3478D4),
    infoSoft: Color(0x143478D4),
    purple: Color(0xFF7958C8),
    purpleSoft: Color(0x147958C8),
    navBar: Color(0xF2FFFFFF),
    navInactive: Color(0xFF858CA0),
    divider: Color(0xFFE7E9F1),
    shimmer: Color(0xFFE9EBF3),
    waveform: Color(0xFF6558D9),
    progressTrack: Color(0xFFE2E5EF),
    shadow: Color(0x140F1730),
    primaryGradient: LinearGradient(
      begin: AlignmentDirectional.centerStart,
      end: AlignmentDirectional.centerEnd,
      colors: [Color(0xFF796DEB), Color(0xFF5145C2)],
    ),
    cardGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFFFFFF), Color(0xFFF5F6FB)],
    ),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? card,
    Color? cardElevated,
    Color? border,
    Color? borderSubtle,
    Color? primary,
    Color? primaryDim,
    Color? primaryGlow,
    Color? primarySoft,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? textOnPrimary,
    Color? success,
    Color? successSoft,
    Color? warning,
    Color? warningSoft,
    Color? danger,
    Color? dangerSoft,
    Color? info,
    Color? infoSoft,
    Color? purple,
    Color? purpleSoft,
    Color? navBar,
    Color? navInactive,
    Color? divider,
    Color? shimmer,
    Color? waveform,
    Color? progressTrack,
    Color? shadow,
    LinearGradient? primaryGradient,
    LinearGradient? cardGradient,
  }) {
    return AppColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      cardElevated: cardElevated ?? this.cardElevated,
      border: border ?? this.border,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      primary: primary ?? this.primary,
      primaryDim: primaryDim ?? this.primaryDim,
      primaryGlow: primaryGlow ?? this.primaryGlow,
      primarySoft: primarySoft ?? this.primarySoft,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      textOnPrimary: textOnPrimary ?? this.textOnPrimary,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      info: info ?? this.info,
      infoSoft: infoSoft ?? this.infoSoft,
      purple: purple ?? this.purple,
      purpleSoft: purpleSoft ?? this.purpleSoft,
      navBar: navBar ?? this.navBar,
      navInactive: navInactive ?? this.navInactive,
      divider: divider ?? this.divider,
      shimmer: shimmer ?? this.shimmer,
      waveform: waveform ?? this.waveform,
      progressTrack: progressTrack ?? this.progressTrack,
      shadow: shadow ?? this.shadow,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      cardGradient: cardGradient ?? this.cardGradient,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardElevated: Color.lerp(cardElevated, other.cardElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDim: Color.lerp(primaryDim, other.primaryDim, t)!,
      primaryGlow: Color.lerp(primaryGlow, other.primaryGlow, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textOnPrimary: Color.lerp(textOnPrimary, other.textOnPrimary, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoSoft: Color.lerp(infoSoft, other.infoSoft, t)!,
      purple: Color.lerp(purple, other.purple, t)!,
      purpleSoft: Color.lerp(purpleSoft, other.purpleSoft, t)!,
      navBar: Color.lerp(navBar, other.navBar, t)!,
      navInactive: Color.lerp(navInactive, other.navInactive, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      shimmer: Color.lerp(shimmer, other.shimmer, t)!,
      waveform: Color.lerp(waveform, other.waveform, t)!,
      progressTrack: Color.lerp(progressTrack, other.progressTrack, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      primaryGradient: primaryGradient,
      cardGradient: cardGradient,
    );
  }
}

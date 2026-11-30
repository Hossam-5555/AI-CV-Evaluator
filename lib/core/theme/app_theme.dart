import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  static ThemeData _build({
    required AppColors colors,
    required bool arabic,
    required Brightness brightness,
  }) {
    final styles = AppTextStyles.build(colors, arabic: arabic);
    final base = brightness == Brightness.dark
        ? ThemeData.dark(useMaterial3: true)
        : ThemeData.light(useMaterial3: true);
    final fontTextTheme = arabic
        ? GoogleFonts.cairoTextTheme(base.textTheme)
        : GoogleFonts.poppinsTextTheme(base.textTheme);

    return base.copyWith(
      brightness: brightness,
      scaffoldBackgroundColor: colors.background,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.primary,
        onPrimary: colors.textOnPrimary,
        secondary: colors.primaryDim,
        onSecondary: colors.textOnPrimary,
        surface: colors.surface,
        onSurface: colors.textPrimary,
        error: colors.danger,
        onError: colors.textOnPrimary,
        outline: colors.border,
      ),
      textTheme: fontTextTheme.apply(
        bodyColor: colors.textPrimary,
        displayColor: colors.textPrimary,
      ),
      extensions: <ThemeExtension<dynamic>>[colors, styles],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        titleTextStyle: styles.headlineMedium,
        iconTheme: IconThemeData(color: colors.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: colors.card,
        elevation: brightness == Brightness.light ? 1 : 0,
        shadowColor: colors.shadow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colors.borderSubtle),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.cardElevated,
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
        hintStyle: styles.bodyMedium,
        labelStyle: styles.labelMedium,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.primary;
          }
          return colors.textMuted;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.primarySoft;
          }
          return colors.border;
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: colors.primary,
        inactiveTrackColor: colors.progressTrack,
        thumbColor: colors.primary,
        overlayColor: colors.primaryGlow,
        trackHeight: 4,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.cardElevated,
        selectedColor: colors.primarySoft,
        labelStyle: styles.labelMedium,
        side: BorderSide(color: colors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 8),
      ),
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: 1,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors.primary,
        linearTrackColor: colors.progressTrack,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.cardElevated,
        contentTextStyle: styles.bodyMedium.copyWith(color: colors.textPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colors.navBar,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.navInactive,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colors.surface,
        selectedIconTheme: IconThemeData(color: colors.primary),
        unselectedIconTheme: IconThemeData(color: colors.navInactive),
        selectedLabelTextStyle: styles.labelMedium.copyWith(color: colors.primary),
        unselectedLabelTextStyle: styles.labelMedium,
        indicatorColor: colors.primarySoft,
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        menuStyle: MenuStyle(
          backgroundColor: WidgetStateProperty.all(colors.cardElevated),
        ),
      ),
    );
  }

  static ThemeData lightEn = _build(
    colors: AppColors.light,
    arabic: false,
    brightness: Brightness.light,
  );

  static ThemeData darkEn = _build(
    colors: AppColors.dark,
    arabic: false,
    brightness: Brightness.dark,
  );

  static ThemeData lightAr = _build(
    colors: AppColors.light,
    arabic: true,
    brightness: Brightness.light,
  );

  static ThemeData darkAr = _build(
    colors: AppColors.dark,
    arabic: true,
    brightness: Brightness.dark,
  );
}

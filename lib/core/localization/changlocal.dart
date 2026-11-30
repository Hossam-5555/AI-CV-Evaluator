import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/myservices.dart';
import '../theme/app_theme.dart';

class LocalController extends GetxController {
  Myservisec myservisec = Get.find();

  late Locale language;
  var selectedTheme = 'System'.obs;
  ThemeData apptheme = AppTheme.darkEn;

  void changeLang(String codeLang) {
    final locale = Locale(codeLang);
    language = locale;
    myservisec.sharedPreferences.setString('lang', codeLang);
    Get.updateLocale(locale);
    _updateThemeLogic();
  }

  /// Theme preference: 'System' | 'Light' | 'Dark'
  void changeTheme(String theme) {
    selectedTheme.value = theme;
    myservisec.sharedPreferences.setString('theme_mode', theme);
    _updateThemeLogic();
  }

  ThemeMode get themeMode {
    switch (selectedTheme.value) {
      case 'Light':
        return ThemeMode.light;
      case 'Dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  ThemeData get lightThemeData {
    final lang = myservisec.sharedPreferences.getString('lang') ?? 'en';
    return lang == 'ar' ? AppTheme.lightAr : AppTheme.lightEn;
  }

  ThemeData get darkThemeData {
    final lang = myservisec.sharedPreferences.getString('lang') ?? 'en';
    return lang == 'ar' ? AppTheme.darkAr : AppTheme.darkEn;
  }

  void _updateThemeLogic() {
    final lang = myservisec.sharedPreferences.getString('lang') ?? 'en';
    final themePref = selectedTheme.value;

    ThemeMode mode;
    ThemeData themeData;

    if (themePref == 'Light') {
      mode = ThemeMode.light;
      themeData = (lang == 'ar') ? AppTheme.lightAr : AppTheme.lightEn;
    } else if (themePref == 'Dark') {
      mode = ThemeMode.dark;
      themeData = (lang == 'ar') ? AppTheme.darkAr : AppTheme.darkEn;
    } else {
      mode = ThemeMode.system;
      final isDeviceDark = Get.isPlatformDarkMode;
      if (lang == 'ar') {
        themeData = isDeviceDark ? AppTheme.darkAr : AppTheme.lightAr;
      } else {
        themeData = isDeviceDark ? AppTheme.darkEn : AppTheme.lightEn;
      }
    }

    apptheme = themeData;
    Get.changeThemeMode(mode);
    Get.changeTheme(themeData);
    update();
  }

  @override
  void onInit() {
    final sharedPreflang = myservisec.sharedPreferences.getString('lang');
    language = (sharedPreflang == 'ar')
        ? const Locale('ar')
        : const Locale('en');

    selectedTheme.value =
        myservisec.sharedPreferences.getString('theme_mode') ?? 'System';

    _updateThemeLogic();
    super.onInit();
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import 'core/constants/app_constants.dart';
import 'core/localization/changlocal.dart';
import 'core/localization/translation.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';
import 'core/services/myservices.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialservisec();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const HireSenseApp());
}

class HireSenseApp extends StatelessWidget {
  const HireSenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LocalController(), permanent: true);
    final loggedIn =
        Get.find<Myservisec>().sharedPreferences.getBool(
          AppConstants.keyIsLoggedIn,
        ) ??
        false;

    return Obx(() {
      // Observe theme preference so System / Light / Dark rebuild GetMaterialApp.
      final _ = controller.selectedTheme.value;
      final langCode = controller.language.languageCode;

      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness:
              controller.themeMode == ThemeMode.light
              ? Brightness.dark
              : controller.themeMode == ThemeMode.dark
              ? Brightness.light
              : (Get.isPlatformDarkMode ? Brightness.light : Brightness.dark),
        ),
      );

      return GetMaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        translations: Mytransilation(),
        locale: controller.language,
        fallbackLocale: const Locale('en'),
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: controller.lightThemeData,
        darkTheme: controller.darkThemeData,
        themeMode: controller.themeMode,
        initialRoute: loggedIn ? AppRoutes.shell : AppRoutes.login,
        getPages: AppPages.pages,
        defaultTransition: Transition.cupertino,
        builder: (context, child) {
          // Ensure langCode is read so Obx tracks language-driven theme swap.
          final _ = langCode;
          return child ?? const SizedBox.shrink();
        },
      );
    });
  }
}

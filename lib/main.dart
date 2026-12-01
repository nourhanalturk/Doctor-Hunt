import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/routes/routes.dart';
import 'package:tender/core/extensions/extensions.dart';
import 'config/constants/env_constants.dart';
import 'core/local/locale_controller.dart';
import 'core/local/locales.dart';
import 'core/storage/local/app_settings_prefs.dart';

void main() async {
  await initModule();

  // Old builds could store translated labels ("Arabic") instead of "ar" in
  // the shared `locale` key. Normalize it before EasyLocalization reads it,
  // otherwise it tries to load assets/translations/Arabic.json.
  final AppSettingsPrefs appPrefs = instance<AppSettingsPrefs>();
  await appPrefs.setLocale(appPrefs.getLocale());
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: localeSettings.locales,
      path: translationPath,
      fallbackLocale: localeSettings.defaultLocale,
      startLocale: localeSettings.defaultLocale,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: Get.key,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      debugShowCheckedModeBanner: dotenv.env[EnvConstants.debug].onNullBool(),
      // Follow EasyLocalization's current locale so changing it from Settings
      // rebuilds the whole app (including directionality) immediately.
      locale: context.locale,
      onGenerateRoute: RouteGenerator.getRoute,
      initialRoute: Routes.splash,
    );
  }
}

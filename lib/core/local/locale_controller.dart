import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/extensions/extensions.dart';

import '../../config/di/di.dart';
import '../storage/local/app_settings_prefs.dart';

String translationPath = 'assets/translations';

class LocaleController extends GetxController {
  Locale? locale;
  final AppSettingsPrefs _appSettingsPrefs = instance<AppSettingsPrefs>();

  /// Changes the app locale everywhere. [langCode] must be a real locale code
  /// (`en` or `ar`), never a translated label such as "Arabic"/"العربية".
  Future<void> changeLanguage(
    String langCode, [
    BuildContext? context,
  ]) async {
    final String code = langCode.pareWithDefaultLocale();
    final Locale locale = Locale(code);
    final BuildContext? ctx = context ?? Get.context;
    final easyLocalization = ctx == null ? null : EasyLocalization.of(ctx);

    await _appSettingsPrefs.setLocale(code);
    if (easyLocalization != null &&
        easyLocalization.supportedLocales.contains(locale)) {
      await easyLocalization.setLocale(locale);
    }

    this.locale = locale;
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    super.onInit();
    final String appLocale =
        _appSettingsPrefs.getLocale().pareWithDefaultLocale();
    locale = _getLocaleFromString(appLocale);
  }

  Locale _getLocaleFromString(String appLocale) {
    switch (appLocale) {
      case 'ar':
        return const Locale('ar');
      default:
        return const Locale('en');
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/config/constants/constants.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/local/locale_controller.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/routes/routes.dart';
import 'package:tender/core/storage/local/app_settings_prefs.dart';
import 'package:tender/core/widgets/modern_language_sheet.dart';
import 'package:tender/features/main_container/presentation/controller/main_container_controller.dart';

class SettingsController extends GetxController {
  final AppSettingsPrefs prefs = instance<AppSettingsPrefs>();

  String language = '';
  bool textMessagesValue = true;
  bool phoneCallsValue = false;
  bool showNotificationSettings = false;

  void onTextMessagesValueChanged(bool value) {
    textMessagesValue = value;
    prefs.setTextMessagesEnabled(value);
    update();
  }

  void onPhoneCallsValueChanged(bool value) {
    phoneCallsValue = value;
    prefs.setPhoneCallsEnabled(value);
    update();
  }

  void toggleNotificationSettings() {
    showNotificationSettings = !showNotificationSettings;
    update();
  }

  void getLanguage() {
    final bool isEnglish = prefs.getLocale() == Constants.english;
    language = isEnglish ? ManagerStrings.english : ManagerStrings.arabic;
    update();
  }

  Future<void> changeLanguage(String langCode, BuildContext context) async {
    final LocaleController localeController =
        Get.isRegistered<LocaleController>()
            ? Get.find<LocaleController>()
            : Get.put<LocaleController>(LocaleController());
    await localeController.changeLanguage(langCode, context);
    getLanguage();
  }

  void showLanguageOptions(BuildContext context) {
    showModernLanguageSheet(
      context: context,
      onEnglish: (sheetContext) {
        Navigator.of(sheetContext).pop();
        changeLanguage(Constants.english, context);
      },
      onArabic: (sheetContext) {
        Navigator.of(sheetContext).pop();
        changeLanguage(Constants.arabic, context);
      },
    );
  }

  void openAccount() => Get.toNamed(Routes.profile);
  void openHealthSummary() => Get.toNamed(Routes.profileRecordsInfo);
  void openAbout() => Get.toNamed(Routes.privacyAndPolicy);

  Future<void> logOut() async {
    if (Get.isRegistered<MainContainerController>()) {
      await Get.find<MainContainerController>().logOut();
    }
  }

  @override
  void onInit() {
    textMessagesValue = prefs.getTextMessagesEnabled();
    phoneCallsValue = prefs.getPhoneCallsEnabled();
    getLanguage();
    super.onInit();
  }
}

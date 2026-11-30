import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_opacity.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/main_background.dart';
import 'package:tender/core/widgets/modern_care_header.dart';
import 'package:tender/core/widgets/modern_settings_tile.dart';
import 'package:tender/features/settings/presentation/controller/settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: GetBuilder<SettingsController>(
        builder: (controller) {
          return ListView(
            padding: const EdgeInsets.only(bottom: ManagerHeight.h100),
            children: [
              ModernCareHeader(
                icon: Icons.settings_outlined,
                title: ManagerStrings.settings,
                subtitle: ManagerStrings.settingsSubtitle,
                countLabel: controller.language,
              ),
              const SizedBox(height: ManagerHeight.h22),
              modernSettingsSectionTitle(ManagerStrings.accountSettings),
              modernSettingsTile(
                icon: Icons.lock_outline_rounded,
                color: ManagerColors.redColor,
                title: ManagerStrings.changePassword,
                onTap: controller.openAccount,
              ),
              modernSettingsTile(
                icon: Icons.notifications_none_rounded,
                color: ManagerColors.mintPrimary,
                title: ManagerStrings.notifications,
                onTap: controller.toggleNotificationSettings,
                trailing: Icon(
                  controller.showNotificationSettings
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  size: ManagerIconSize.s20,
                  color: ManagerColors.mintPrimary,
                ),
              ),
              if (controller.showNotificationSettings)
                GlassCard(
                  margin: const EdgeInsets.symmetric(
                    horizontal: ManagerWidth.w20,
                    vertical: ManagerHeight.h5,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: ManagerWidth.w16,
                    vertical: ManagerHeight.h8,
                  ),
                  child: Column(
                    children: [
                      _switchRow(
                        label: ManagerStrings.textMessages,
                        value: controller.textMessagesValue,
                        onChanged: controller.onTextMessagesValueChanged,
                      ),
                      _switchRow(
                        label: ManagerStrings.phoneCalls,
                        value: controller.phoneCallsValue,
                        onChanged: controller.onPhoneCallsValueChanged,
                      ),
                    ],
                  ),
                ),
              modernSettingsTile(
                icon: Icons.bar_chart_rounded,
                color: ManagerColors.babyBlue,
                title: ManagerStrings.statistics,
                onTap: controller.openHealthSummary,
              ),
              modernSettingsTile(
                icon: Icons.info_outline_rounded,
                color: ManagerColors.orange,
                title: ManagerStrings.aboutUs,
                onTap: controller.openAbout,
              ),
              modernSettingsSectionTitle(ManagerStrings.moreOptions),
              modernSettingsTile(
                icon: Icons.language_rounded,
                color: ManagerColors.mintPrimary,
                title: ManagerStrings.languages,
                onTap: () => controller.showLanguageOptions(context),
                trailing: Text(
                  controller.language,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s12,
                    color: ManagerColors.mintPrimary,
                  ),
                ),
              ),
              _infoTile(
                icon: Icons.attach_money_rounded,
                color: ManagerColors.mintPrimaryLight,
                title: ManagerStrings.currency,
                value: '${ManagerStrings.dollarSign}${ManagerStrings.sUsd}',
              ),
              _infoTile(
                icon: Icons.link_rounded,
                color: ManagerColors.mintPrimaryLight,
                title: ManagerStrings.linkedAccounts,
                value: '${ManagerStrings.facebook}, ${ManagerStrings.google}',
              ),
              modernSettingsTile(
                icon: Icons.logout_rounded,
                color: ManagerColors.redColor,
                title: ManagerStrings.logOut,
                onTap: controller.logOut,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _switchRow({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontFamily: ManagerFontFamily.fontFamily,
              fontSize: ManagerFontSize.s13,
              color: ManagerColors.mintInk,
            ),
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: ManagerColors.white,
          activeTrackColor: ManagerColors.mintPrimary,
        ),
      ],
    );
  }

  Widget _infoTile({
    required IconData icon,
    required Color color,
    required String title,
    required String value,
  }) {
    return GlassCard(
      margin: const EdgeInsets.symmetric(
        horizontal: ManagerWidth.w20,
        vertical: ManagerHeight.h5,
      ),
      padding: const EdgeInsets.all(ManagerWidth.w12),
      child: Row(
        children: [
          Container(
            width: ManagerWidth.w42,
            height: ManagerHeight.h42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: ManagerOpacity.op0_15),
            ),
            child: Icon(icon, size: ManagerIconSize.s20, color: color),
          ),
          const SizedBox(width: ManagerWidth.w12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontFamily: ManagerFontFamily.fontFamily,
                fontSize: ManagerFontSize.s14,
                fontWeight: FontWeight.w700,
                color: ManagerColors.mintInk,
              ),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: ManagerFontFamily.fontFamily,
                fontSize: ManagerFontSize.s12,
                color: ManagerColors.mutedText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';

void showModernLanguageSheet({
  required BuildContext context,
  required ValueChanged<BuildContext> onEnglish,
  required ValueChanged<BuildContext> onArabic,
}) {
  showModalBottomSheet(
    useSafeArea: true,
    backgroundColor: ManagerColors.transparent,
    context: context,
    builder: (sheetContext) => Padding(
      padding: const EdgeInsets.all(ManagerWidth.w16),
      child: GlassCard(
        margin: EdgeInsets.zero,
        padding: const EdgeInsets.all(ManagerWidth.w16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              ManagerStrings.languages,
              style: TextStyle(
                fontFamily: ManagerFontFamily.fontFamily,
                fontSize: ManagerFontSize.s18,
                fontWeight: FontWeight.w900,
                color: ManagerColors.mintInk,
              ),
            ),
            const SizedBox(height: ManagerHeight.h10),
            _languageOption(
              label: ManagerStrings.arabic,
              onTap: () => onArabic(sheetContext),
            ),
            _languageOption(
              label: ManagerStrings.english,
              onTap: () => onEnglish(sheetContext),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _languageOption({
  required String label,
  required VoidCallback onTap,
}) {
  return Padding(
    padding: const EdgeInsets.only(top: ManagerHeight.h8),
    child: Material(
      color: ManagerColors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(ManagerRadius.r20),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: ManagerWidth.w12,
            vertical: ManagerHeight.h12,
          ),
          decoration: BoxDecoration(
            color: ManagerColors.mintSurface,
            borderRadius: BorderRadius.circular(ManagerRadius.r20),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.language_rounded,
                size: ManagerIconSize.s20,
                color: ManagerColors.mintPrimary,
              ),
              const SizedBox(width: ManagerWidth.w12),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s14,
                    fontWeight: FontWeight.w700,
                    color: ManagerColors.mintInk,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: ManagerIconSize.s20,
                color: ManagerColors.mintPrimary,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

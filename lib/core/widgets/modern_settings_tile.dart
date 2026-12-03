import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_opacity.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';

Widget modernSettingsSectionTitle(String title) {
  return Padding(
    padding: const EdgeInsetsDirectional.only(
      start: ManagerWidth.w22,
      top: ManagerHeight.h16,
      bottom: ManagerHeight.h6,
    ),
    child: Text(
      title,
      style: TextStyle(
        fontFamily: ManagerFontFamily.fontFamily,
        fontSize: ManagerFontSize.s16,
        fontWeight: FontWeight.w900,
        color: ManagerColors.mintInk,
      ),
    ),
  );
}

Widget modernSettingsTile({
  required IconData icon,
  required Color color,
  required String title,
  required VoidCallback onTap,
  Widget? trailing,
}) {
  return GlassCard(
    margin: const EdgeInsets.symmetric(
      horizontal: ManagerWidth.w20,
      vertical: ManagerHeight.h5,
    ),
    padding: const EdgeInsets.all(ManagerWidth.w12),
    onTap: onTap,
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
        trailing ??
            const Icon(
              Icons.chevron_right_rounded,
              size: ManagerIconSize.s20,
              color: ManagerColors.mintPrimary,
            ),
      ],
    ),
  );
}

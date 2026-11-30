import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';

Widget medicineItem({required String imagePath, required String title}) {
  return GlassCard(
    margin: const EdgeInsets.symmetric(
      horizontal: ManagerWidth.w8,
      vertical: ManagerHeight.h6,
    ),
    padding: const EdgeInsets.all(ManagerWidth.w12),
    child: SizedBox(
      height: ManagerHeight.h170,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: ManagerWidth.w90,
            height: ManagerHeight.h90,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ManagerColors.mintMist,
            ),
            child: Padding(
              padding: const EdgeInsets.all(ManagerWidth.w20),
              child: SvgPicture.asset(
                imagePath,
                placeholderBuilder: (_) => const Icon(
                  Icons.medical_services_outlined,
                  size: ManagerIconSize.s40,
                  color: ManagerColors.mintPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(height: ManagerHeight.h16),
          Text(
            title,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: ManagerFontFamily.fontFamily,
              fontSize: ManagerFontSize.s14,
              fontWeight: FontWeight.w700,
              color: ManagerColors.mintInk,
            ),
          ),
        ],
      ),
    ),
  );
}

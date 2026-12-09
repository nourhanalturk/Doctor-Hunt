import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_opacity.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_width.dart';

class SupportedRibbonBadge extends StatelessWidget {
  const SupportedRibbonBadge({
    super.key,
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.only(
        start: ManagerWidth.w8,
        end: ManagerWidth.w10,
        top: ManagerHeight.h6,
        bottom: ManagerHeight.h6,
      ),
      decoration: BoxDecoration(
        color: ManagerColors.mintSupport,
        borderRadius: const BorderRadiusDirectional.only(
          topEnd: Radius.circular(ManagerRadius.r12),
          bottomStart: Radius.circular(ManagerRadius.r12),
          topStart: Radius.circular(ManagerRadius.r4),
          bottomEnd: Radius.circular(ManagerRadius.r4),
        ),
        border: Border.all(
          color: ManagerColors.white.withValues(alpha: ManagerOpacity.op0_9),
          width: ManagerWidth.w1,
        ),
        boxShadow: [
          BoxShadow(
            color: ManagerColors.black.withValues(alpha: ManagerOpacity.op0_18),
            blurRadius: ManagerWidth.w8,
            offset: const Offset(ManagerWidth.w0, ManagerHeight.h2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            ManagerIcons.volunteerActivism,
            size: ManagerIconSize.s12,
            color: ManagerColors.white,
          ),
          const SizedBox(width: ManagerWidth.w6),
          Text(
            label,
            maxLines: 1,
            style: TextStyle(
              fontFamily: ManagerFontFamily.fontFamily,
              fontSize: ManagerFontSize.s10,
              fontWeight: FontWeight.w800,
              color: ManagerColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
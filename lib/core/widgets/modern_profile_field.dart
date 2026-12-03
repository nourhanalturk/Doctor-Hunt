import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';

class ModernProfileField extends StatelessWidget {
  const ModernProfileField({
    super.key,
    required this.label,
    required this.controller,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.suffix,
    this.maxLines = 1,
    this.onChanged,
    this.inputFormatters,
  });

  final String label;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType keyboardType;
  final Widget? suffix;
  final int maxLines;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: ManagerFontFamily.fontFamily,
            fontSize: ManagerFontSize.s13,
            fontWeight: FontWeight.w700,
            color: ManagerColors.mintInk,
          ),
        ),
        const SizedBox(height: ManagerHeight.h8),
        GlassCard(
          margin: EdgeInsets.zero,
          padding: const EdgeInsets.symmetric(
            horizontal: ManagerWidth.w12,
            vertical: ManagerHeight.h4,
          ),
          borderRadius: ManagerRadius.r20,
          blur: ManagerHeight.h8,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            onChanged: onChanged,
            inputFormatters: inputFormatters,
            style: TextStyle(
              fontFamily: ManagerFontFamily.fontFamily,
              fontSize: ManagerFontSize.s14,
              color: ManagerColors.mintInk,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              prefixIcon: Icon(
                icon,
                size: ManagerIconSize.s18,
                color: ManagerColors.mintPrimary,
              ),
              suffixIcon: suffix,
              hintText: label,
              hintStyle: TextStyle(
                fontFamily: ManagerFontFamily.fontFamily,
                fontSize: ManagerFontSize.s13,
                color: ManagerColors.mutedText,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

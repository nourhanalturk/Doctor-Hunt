import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_width.dart';

class ModernActionButton extends StatelessWidget {
  const ModernActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.filled = true,
    this.enabled = true,
    this.expanded = true,
    this.height = ManagerHeight.h50,
    this.fontSize = ManagerFontSize.s14,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool filled;
  final bool enabled;
  final bool expanded;
  final double height;
  final double fontSize;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final bool showSpinner = isLoading;
    final VoidCallback? action = enabled && !showSpinner ? onPressed : null;

    return SizedBox(
      width: expanded ? double.infinity : null,
      height: height,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: action,
          borderRadius: BorderRadius.circular(ManagerRadius.r999),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: ManagerWidth.w12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ManagerRadius.r999),
              gradient: filled && enabled
                  ? const LinearGradient(
                      begin: AlignmentDirectional.topStart,
                      end: AlignmentDirectional.bottomEnd,
                      colors: [
                        ManagerColors.mintPrimary,
                        ManagerColors.mintPrimaryLight,
                      ],
                    )
                  : null,
              color: filled
                  ? (enabled ? null : ManagerColors.mintDisabled)
                  : ManagerColors.glassWhiteStrong,
              border: filled
                  ? null
                  : Border.all(
                      color: ManagerColors.mintLight,
                      width: ManagerWidth.w1_3,
                    ),
              boxShadow: filled && enabled
                  ? const [
                      BoxShadow(
                        color: ManagerColors.mintShadowStrong,
                        blurRadius: ManagerHeight.h14,
                        offset: Offset(ManagerWidth.w0, ManagerHeight.h6),
                      ),
                    ]
                  : const [],
            ),
            child: showSpinner
                ? Center(
                    child: SizedBox(
                      width: ManagerIconSize.s20,
                      height: ManagerIconSize.s20,
                      child: CircularProgressIndicator(
                        strokeWidth: ManagerWidth.w2,
                        color: filled ? Colors.white : ManagerColors.mintPrimary,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize:
                        expanded ? MainAxisSize.max : MainAxisSize.min,
                    children: [
                      // Flexible keeps long labels from overflowing when two
                      // buttons share one row.
                      Flexible(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: ManagerFontFamily.fontFamily,
                            fontSize: fontSize,
                            fontWeight: FontWeight.w800,
                            color: filled
                                ? ManagerColors.white
                                : ManagerColors.mintPrimary,
                          ),
                        ),
                      ),
                      if (icon != null) ...[
                        const SizedBox(width: ManagerWidth.w6),
                        Icon(
                          icon,
                          size: ManagerIconSize.s16,
                          color: filled
                              ? ManagerColors.white
                              : ManagerColors.mintPrimary,
                        ),
                      ],
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

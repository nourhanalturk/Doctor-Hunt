import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';

Widget bookingAppointmentCard({
  required String patientName,
  required String? imageUrl,
  required String date,
  required String time,
  String? statusLabel,
  String? supportLabel,
  String? reviewLabel,
  VoidCallback? onReview,
  required VoidCallback onDetails,
}) {
  return Container(
    margin: const EdgeInsetsDirectional.only(start: 20, end: 20, bottom: 14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0A000000),
          blurRadius: 20,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onDetails,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFDFF4E9),
                      image: (imageUrl ?? '').isEmpty
                          ? null
                          : DecorationImage(
                              image: NetworkImage(imageUrl!),
                              fit: BoxFit.cover,
                            ),
                    ),
                    child: (imageUrl ?? '').isEmpty
                        ? const Icon(
                            Icons.person,
                            size: 26,
                            color: Color(0xFF168A57),
                          )
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          patientName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: ManagerFontFamily.fontFamily,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E2422),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              size: 13,
                              color: Color(0xFF7E8A86),
                            ),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                '$date • $time',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: ManagerFontFamily.fontFamily,
                                  fontSize: 12.5,
                                  color: Color(0xFF7E8A86),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (statusLabel != null && statusLabel.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDDF5E8),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            statusLabel,
                            style: TextStyle(
                              fontFamily: ManagerFontFamily.fontFamily,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF168A57),
                            ),
                          ),
                        ),
                      if (supportLabel != null && supportLabel.isNotEmpty) ...[
                        if (statusLabel != null && statusLabel.isNotEmpty)
                          const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF3D6),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            supportLabel,
                            style: TextStyle(
                              fontFamily: ManagerFontFamily.fontFamily,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFB07A00),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  if (reviewLabel != null && reviewLabel.isNotEmpty) ...[
                    Material(
                      color: ManagerColors.mintSurface,
                      borderRadius: BorderRadius.circular(ManagerRadius.r999),
                      child: InkWell(
                        onTap: onReview,
                        borderRadius: BorderRadius.circular(ManagerRadius.r999),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: ManagerWidth.w12,
                            vertical: ManagerHeight.h6,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                onReview == null
                                    ? Icons.check_circle_rounded
                                    : Icons.star_rounded,
                                size: ManagerIconSize.s16,
                                color: onReview == null
                                    ? ManagerColors.mutedText
                                    : ManagerColors.mintPrimary,
                              ),
                              const SizedBox(width: ManagerWidth.w6),
                              Text(
                                reviewLabel,
                                style: TextStyle(
                                  fontFamily: ManagerFontFamily.fontFamily,
                                  fontSize: ManagerFontSize.s12,
                                  fontWeight: FontWeight.w700,
                                  color: onReview == null
                                      ? ManagerColors.mutedText
                                      : ManagerColors.mintPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                  const Spacer(),
                  TextButton.icon(
                    onPressed: onDetails,
                    icon: const Icon(
                      Icons.visibility_outlined,
                      size: 16,
                      color: Color(0xFF168A57),
                    ),
                    label: Text(
                      ManagerStrings.viewDetails,
                      style: TextStyle(
                        fontFamily: ManagerFontFamily.fontFamily,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF168A57),
                      ),
                    ),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

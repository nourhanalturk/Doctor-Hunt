import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_images.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';

/// Glass record tile shared by Medical Records and Patient Details.
Widget modernRecordCard({
  required String diseaseName,
  required String doctorName,
  required dynamic reportDate,
  required String imageUrl,
  required VoidCallback onTap,
}) {
  final String subtitle = [
    doctorName.trim(),
    _formatDate(reportDate),
  ].where((part) => part.isNotEmpty).join('  •  ');

  return GlassCard(
    margin: const EdgeInsets.symmetric(
      horizontal: ManagerWidth.w20,
      vertical: ManagerHeight.h7,
    ),
    padding: const EdgeInsets.all(ManagerWidth.w12),
    onTap: onTap,
    child: Row(
      children: [
        _thumb(imageUrl),
        const SizedBox(width: ManagerWidth.w12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                diseaseName.trim().isEmpty ? '—' : diseaseName.trim(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: ManagerFontFamily.fontFamily,
                  fontSize: ManagerFontSize.s15,
                  fontWeight: FontWeight.w900,
                  color: ManagerColors.mintInk,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: ManagerHeight.h4),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s12,
                    color: ManagerColors.mutedText,
                  ),
                ),
              ],
            ],
          ),
        ),
        const Icon(
          Icons.chevron_right_rounded,
          size: ManagerIconSize.s20,
          color: ManagerColors.mintPrimary,
        ),
      ],
    ),
  );
}

Widget _thumb(String url) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(ManagerRadius.r12),
    child: SizedBox(
      width: ManagerWidth.w50,
      height: ManagerHeight.h50,
      child: url.trim().isEmpty
          ? Image.asset(
              ManagerImages.defaultDoctorImage,
              fit: BoxFit.cover,
            )
          : Image.network(
              url.trim(),
              fit: BoxFit.cover,
              cacheWidth: ManagerWidth.w100.toInt(),
              errorBuilder: (_, __, ___) => Image.asset(
                ManagerImages.defaultDoctorImage,
                fit: BoxFit.cover,
              ),
            ),
    ),
  );
}

String _formatDate(dynamic value) {
  if (value == null) return '';
  if (value is DateTime) return DateFormat('yyyy-MM-dd').format(value);

  final String text = value.toString().trim();
  if (text.isEmpty) return '';
  final DateTime? parsed = DateTime.tryParse(text);
  return parsed == null ? text : DateFormat('yyyy-MM-dd').format(parsed);
}

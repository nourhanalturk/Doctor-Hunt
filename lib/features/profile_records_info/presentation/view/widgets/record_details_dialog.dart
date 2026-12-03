import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_images.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';

Widget recordDetailsDialog({
  required String diseaseName,
  required String description,
  required String doctorName,
  required String reportDate,
  required String medicineNames,
  required String recordFor,
  String? imagePath,
}) {
  return Dialog(
    backgroundColor: ManagerColors.transparent,
    insetPadding: const EdgeInsets.symmetric(
      horizontal: ManagerWidth.w20,
      vertical: ManagerHeight.h24,
    ),
    child: GlassCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(ManagerWidth.w16),
      borderRadius: ManagerRadius.r28,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: ManagerWidth.w42,
                height: ManagerHeight.h42,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: ManagerColors.mintSurface,
                ),
                child: const Icon(
                  Icons.medical_information_outlined,
                  size: ManagerIconSize.s20,
                  color: ManagerColors.mintPrimary,
                ),
              ),
              const SizedBox(width: ManagerWidth.w12),
              Expanded(
                child: Text(
                  diseaseName.isEmpty ? ManagerStrings.patientRecords : diseaseName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s18,
                    fontWeight: FontWeight.w900,
                    color: ManagerColors.mintInk,
                  ),
                ),
              ),
              InkWell(
                onTap: Get.back,
                borderRadius: BorderRadius.circular(ManagerRadius.r999),
                child: const Padding(
                  padding: EdgeInsets.all(ManagerWidth.w6),
                  child: Icon(
                    Icons.close_rounded,
                    size: ManagerIconSize.s20,
                    color: ManagerColors.mutedText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: ManagerHeight.h16),
          if ((imagePath ?? '').trim().isNotEmpty) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(ManagerRadius.r20),
              child: Image.network(
                imagePath!.trim(),
                height: ManagerHeight.h140,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Image.asset(
                  ManagerImages.defaultDoctorImage,
                  height: ManagerHeight.h140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: ManagerHeight.h16),
          ],
          _detailRow(
            icon: Icons.person_outline_rounded,
            label: ManagerStrings.doctorName,
            value: doctorName,
          ),
          _detailRow(
            icon: Icons.calendar_today_outlined,
            label: ManagerStrings.reportDate,
            value: reportDate,
          ),
          _detailRow(
            icon: Icons.medication_outlined,
            label: ManagerStrings.medicineNames,
            value: medicineNames,
          ),
          _detailRow(
            icon: Icons.folder_shared_outlined,
            label: ManagerStrings.recordFor,
            value: recordFor,
          ),
          _detailRow(
            icon: Icons.notes_rounded,
            label: ManagerStrings.description,
            value: description,
          ),
        ],
      ),
    ),
  );
}

Widget _detailRow({
  required IconData icon,
  required String label,
  required String value,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: ManagerHeight.h12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: ManagerIconSize.s18,
          color: ManagerColors.mintPrimary,
        ),
        const SizedBox(width: ManagerWidth.w10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontFamily: ManagerFontFamily.fontFamily,
                  fontSize: ManagerFontSize.s12,
                  color: ManagerColors.mutedText,
                ),
              ),
              const SizedBox(height: ManagerHeight.h4),
              Text(
                value.isEmpty ? '-' : value,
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
      ],
    ),
  );
}

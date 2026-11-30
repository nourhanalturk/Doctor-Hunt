import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:tender/core/widgets/main_background.dart';
import 'package:tender/core/widgets/modern_action_button.dart';
import 'package:tender/core/widgets/modern_profile_field.dart';
import 'package:tender/core/widgets/modern_sub_page_header.dart';
import 'package:tender/features/medical_records/presentation/controller/medical_records_controller.dart';

class AddMedicalRecordView extends StatelessWidget {
  const AddMedicalRecordView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MedicalRecordsController>(
      builder: (controller) {
        return AppScaffold(
          body: ListView(
            padding: const EdgeInsets.only(bottom: ManagerHeight.h30),
            children: [
              ModernSubPageHeader(
                title: ManagerStrings.addARecord,
                subtitle: ManagerStrings.aDetailedHealthHistory,
                onBack: controller.onBack,
              ),
              const SizedBox(height: ManagerHeight.h22),
              _photoStrip(controller),
              const SizedBox(height: ManagerHeight.h16),
              GlassCard(
                margin: const EdgeInsets.symmetric(
                  horizontal: ManagerWidth.w20,
                  vertical: ManagerHeight.h7,
                ),
                padding: const EdgeInsets.all(ManagerWidth.w16),
                child: Column(
                  children: [
                    ModernProfileField(
                      label: ManagerStrings.recordFor,
                      icon: Icons.person_outline_rounded,
                      controller: controller.patientNameController,
                      onChanged: (_) => controller.changePatientName(),
                    ),
                    const SizedBox(height: ManagerHeight.h16),
                    ModernProfileField(
                      label: ManagerStrings.diseaseName,
                      icon: Icons.medical_information_outlined,
                      controller: controller.diseaseNameController,
                    ),
                    const SizedBox(height: ManagerHeight.h16),
                    ModernProfileField(
                      label: ManagerStrings.description,
                      icon: Icons.notes_rounded,
                      controller: controller.description,
                      maxLines: 3,
                    ),
                    const SizedBox(height: ManagerHeight.h16),
                    ModernProfileField(
                      label: ManagerStrings.doctorName,
                      icon: Icons.medical_services_outlined,
                      controller: controller.doctorName,
                    ),
                    const SizedBox(height: ManagerHeight.h16),
                    ModernProfileField(
                      label: ManagerStrings.reportDate,
                      icon: Icons.calendar_today_outlined,
                      keyboardType: TextInputType.datetime,
                      controller: controller.dateController,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[\d/]')),
                        LengthLimitingTextInputFormatter(10),
                      ],
                    ),
                    const SizedBox(height: ManagerHeight.h16),
                    ModernProfileField(
                      label: ManagerStrings.medicineNames,
                      icon: Icons.medication_outlined,
                      controller: controller.medicineNames,
                    ),
                  ],
                ),
              ),
              if (controller.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ManagerWidth.w20,
                    vertical: ManagerHeight.h7,
                  ),
                  child: Text(
                    controller.errorMessage!,
                    style: TextStyle(
                      fontFamily: ManagerFontFamily.fontFamily,
                      fontSize: ManagerFontSize.s12,
                      color: ManagerColors.redColor,
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: ManagerWidth.w20,
                  vertical: ManagerHeight.h16,
                ),
                child: ModernActionButton(
                  label: ManagerStrings.addARecord,
                  icon: Icons.add_rounded,
                  onPressed: controller.addRecord,
                  isLoading: controller.isSaving,
                  enabled: !controller.isUploadingImage,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _photoStrip(MedicalRecordsController controller) {
    return SizedBox(
      height: ManagerHeight.h100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: ManagerWidth.w20),
        itemCount: controller.selectedImage.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: ManagerWidth.w10),
        itemBuilder: (_, index) {
          if (index == controller.selectedImage.length) {
            return _addPhotoTile(controller);
          }
          return ClipRRect(
            borderRadius: BorderRadius.circular(ManagerRadius.r20),
            child: SizedBox(
              width: ManagerWidth.w90,
              height: ManagerHeight.h90,
              child: Image.file(
                File(controller.selectedImage[index].path),
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Image.asset(
                  ManagerImages.defaultDoctorImage,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _addPhotoTile(MedicalRecordsController controller) {
    return GlassCard(
      margin: EdgeInsets.zero,
      padding: EdgeInsets.zero,
      borderRadius: ManagerRadius.r20,
      onTap: controller.isUploadingImage
          ? null
          : () => controller.onUploadFromGalleryPressed(),
      child: SizedBox(
        width: ManagerWidth.w90,
        height: ManagerHeight.h90,
        child: controller.isUploadingImage
            ? Center(
                child: SizedBox(
                  width: ManagerIconSize.s30,
                  height: ManagerIconSize.s30,
                  child: CircularProgressIndicator(
                    strokeWidth: ManagerWidth.w2,
                    color: ManagerColors.mintPrimary,
                  ),
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.add_photo_alternate_outlined,
                    size: ManagerIconSize.s30,
                    color: ManagerColors.mintPrimary,
                  ),
                  const SizedBox(height: ManagerHeight.h4),
                  Text(
                    ManagerStrings.addMoreImages,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: ManagerFontFamily.fontFamily,
                      fontSize: ManagerFontSize.s10,
                      color: ManagerColors.mutedText,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

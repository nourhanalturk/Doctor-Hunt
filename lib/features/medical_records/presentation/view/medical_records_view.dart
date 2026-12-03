import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/main_background.dart';
import 'package:tender/core/widgets/modern_action_button.dart';
import 'package:tender/core/widgets/modern_care_header.dart';
import 'package:tender/core/widgets/modern_empty_state.dart';
import 'package:tender/core/widgets/modern_record_card.dart';
import 'package:tender/features/medical_records/presentation/controller/medical_records_controller.dart';
import 'package:tender/features/profile_records_info/presentation/view/widgets/record_details_dialog.dart';

class MedicalRecordsView extends StatelessWidget {
  const MedicalRecordsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MedicalRecordsController>(
      builder: (controller) {
        return AppScaffold(
          floatingActionButton: FloatingActionButton(
            backgroundColor: ManagerColors.mintPrimary,
            foregroundColor: ManagerColors.white,
            onPressed: () => _showAddOptions(context, controller),
            child: const Icon(Icons.add_rounded),
          ),
          body: RefreshIndicator(
            onRefresh: controller.loadRecords,
            child: ListView(
              padding: const EdgeInsets.only(bottom: ManagerHeight.h100),
              children: [
                ModernCareHeader(
                  icon: Icons.folder_shared_outlined,
                  title: ManagerStrings.medicalRecords,
                  subtitle: ManagerStrings.medicalRecordsSubtitle,
                  countLabel:
                      '${controller.medicalRecords.length} ${ManagerStrings.medicalRecords}',
                ),
                const SizedBox(height: ManagerHeight.h28),
                if (controller.isLoading) ...[
                  _recordShimmer(),
                  _recordShimmer(),
                  _recordShimmer(),
                ],
                if (!controller.isLoading && controller.errorMessage != null)
                  _errorCard(controller),
                if (!controller.isLoading &&
                    controller.errorMessage == null &&
                    controller.medicalRecords.isEmpty)
                  modernEmptyState(
                    icon: Icons.description_outlined,
                    title: ManagerStrings.noRecordsYet,
                    subtitle: ManagerStrings.medicalRecordsSubtitle,
                    buttonText: ManagerStrings.addARecord,
                    buttonIcon: Icons.add_rounded,
                    onPressed: () => _showAddOptions(context, controller),
                  ),
                if (!controller.isLoading &&
                    controller.errorMessage == null)
                  ...controller.medicalRecords.map(
                    (record) => modernRecordCard(
                      diseaseName: record.diseaseName ?? '',
                      doctorName: record.doctorName ?? '',
                      reportDate: record.reportDate,
                      imageUrl: record.imageUrls != null &&
                              record.imageUrls!.isNotEmpty
                          ? record.imageUrls!.first.toString()
                          : '',
                      onTap: () => Get.dialog(
                        recordDetailsDialog(
                          diseaseName: record.diseaseName ?? '',
                          description: record.description ?? '',
                          doctorName: record.doctorName ?? '',
                          reportDate: _formatDate(record.reportDate),
                          medicineNames: record.medicineNames ?? '',
                          recordFor: record.recordFor ?? '',
                          imagePath: record.imageUrls != null &&
                                  record.imageUrls!.isNotEmpty
                              ? record.imageUrls!.first.toString()
                              : null,
                        ),
                      ),
                    ),
                  ),
                if (controller.uploadError != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: ManagerWidth.w20,
                      vertical: ManagerHeight.h7,
                    ),
                    child: Text(
                      '${ManagerStrings.failed}: ${controller.uploadError}',
                      style: TextStyle(
                        fontFamily: ManagerFontFamily.fontFamily,
                        fontSize: ManagerFontSize.s12,
                        color: ManagerColors.redColor,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _errorCard(MedicalRecordsController controller) {
    return GlassCard(
      margin: const EdgeInsets.symmetric(
        horizontal: ManagerWidth.w20,
        vertical: ManagerHeight.h7,
      ),
      padding: const EdgeInsets.all(ManagerWidth.w16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.cloud_off_outlined,
            size: ManagerIconSize.s40,
            color: ManagerColors.mintPrimary,
          ),
          const SizedBox(height: ManagerHeight.h10),
          Text(
            controller.errorMessage ?? '',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: ManagerFontFamily.fontFamily,
              fontSize: ManagerFontSize.s13,
              color: ManagerColors.mutedText,
            ),
          ),
          const SizedBox(height: ManagerHeight.h12),
          ModernActionButton(
            label: ManagerStrings.retry,
            icon: Icons.refresh_rounded,
            filled: false,
            expanded: false,
            onPressed: controller.retry,
          ),
        ],
      ),
    );
  }

  Widget _recordShimmer() {
    return Shimmer.fromColors(
      baseColor: ManagerColors.mintMist,
      highlightColor: ManagerColors.white,
      child: GlassCard(
        margin: const EdgeInsets.symmetric(
          horizontal: ManagerWidth.w20,
          vertical: ManagerHeight.h7,
        ),
        padding: const EdgeInsets.all(ManagerWidth.w12),
        child: Row(
          children: [
            Container(
              width: ManagerWidth.w50,
              height: ManagerHeight.h50,
              decoration: BoxDecoration(
                color: ManagerColors.white,
                borderRadius: BorderRadius.circular(ManagerRadius.r12),
              ),
            ),
            const SizedBox(width: ManagerWidth.w12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: ManagerHeight.h12, color: ManagerColors.white),
                  const SizedBox(height: ManagerHeight.h8),
                  Container(
                    width: ManagerWidth.w120,
                    height: ManagerHeight.h10,
                    color: ManagerColors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddOptions(BuildContext context, MedicalRecordsController controller) {
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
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
                ManagerStrings.addARecord,
                style: TextStyle(
                  fontFamily: ManagerFontFamily.fontFamily,
                  fontSize: ManagerFontSize.s20,
                  fontWeight: FontWeight.w900,
                  color: ManagerColors.mintInk,
                ),
              ),
              const SizedBox(height: ManagerHeight.h16),
              _option(
                icon: Icons.camera_alt_outlined,
                label: ManagerStrings.takeAPhoto,
                onTap: () {
                  Get.back();
                  controller.onTakePhotoPressed(0);
                },
              ),
              _option(
                icon: Icons.photo_library_outlined,
                label: ManagerStrings.uploadFromGallery,
                onTap: () {
                  Get.back();
                  controller.onUploadFromGalleryPressed(
                    navigateToAddRecord: true,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _option({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ManagerHeight.h8),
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
                Icon(icon, size: ManagerIconSize.s20, color: ManagerColors.mintPrimary),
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

  String _formatDate(dynamic value) {
    if (value == null) return '';
    if (value is DateTime) {
      return '${value.year.toString().padLeft(4, '0')}-'
          '${value.month.toString().padLeft(2, '0')}-'
          '${value.day.toString().padLeft(2, '0')}';
    }
    final String text = value.toString().trim();
    if (text.isEmpty) return '';
    final DateTime? parsed = DateTime.tryParse(text);
    if (parsed == null) return text;
    return '${parsed.year.toString().padLeft(4, '0')}-'
        '${parsed.month.toString().padLeft(2, '0')}-'
        '${parsed.day.toString().padLeft(2, '0')}';
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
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
import 'package:tender/core/widgets/modern_sub_page_header.dart';
import 'package:tender/features/profile_records_info/domain/model/patient_records_model.dart';
import 'package:tender/features/profile_records_info/presentation/controller/profile_records_info_controller.dart';
import 'package:tender/features/profile_records_info/presentation/view/widgets/record_details_dialog.dart';

class ProfileRecordsInfoView extends StatelessWidget {
  const ProfileRecordsInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileRecordsInfoController>(
      builder: (controller) {
        return AppScaffold(
          body: ListView(
            padding: const EdgeInsets.only(bottom: ManagerHeight.h30),
            children: [
              ModernSubPageHeader(
                title: ManagerStrings.profileInfo,
                subtitle: ManagerStrings.patientInfoSubtitle,
                onBack: controller.onBack,
              ),
              const SizedBox(height: ManagerHeight.h22),
              _patientCard(controller),
              _recordsHeader(),
              _recordsBody(controller),
            ],
          ),
        );
      },
    );
  }

  Widget _patientCard(ProfileRecordsInfoController controller) {
    return GlassCard(
      margin: const EdgeInsets.symmetric(
        horizontal: ManagerWidth.w20,
        vertical: ManagerHeight.h7,
      ),
      padding: const EdgeInsets.all(ManagerWidth.w16),
      child: controller.isInfoLoading
          ? const Padding(
              padding: EdgeInsets.symmetric(vertical: ManagerHeight.h30),
              child: Center(
                child: SizedBox(
                  width: ManagerIconSize.s30,
                  height: ManagerIconSize.s30,
                  child: CircularProgressIndicator(
                    strokeWidth: ManagerWidth.w2,
                    color: ManagerColors.mintPrimary,
                  ),
                ),
              ),
            )
          : controller.infoError != null
              ? _cardError(controller.infoError!, controller.getUserInfo)
              : Row(
                  children: [
                    _avatar(controller.patientImage),
                    const SizedBox(width: ManagerWidth.w16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            ManagerStrings.fullName,
                            style: TextStyle(
                              fontFamily: ManagerFontFamily.fontFamily,
                              fontSize: ManagerFontSize.s12,
                              color: ManagerColors.mutedText,
                            ),
                          ),
                          const SizedBox(height: ManagerHeight.h4),
                          Text(
                            controller.patientData.fullName ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: ManagerFontFamily.fontFamily,
                              fontSize: ManagerFontSize.s18,
                              fontWeight: FontWeight.w900,
                              color: ManagerColors.mintInk,
                            ),
                          ),
                          const SizedBox(height: ManagerHeight.h10),
                          Text(
                            ManagerStrings.contactNumber,
                            style: TextStyle(
                              fontFamily: ManagerFontFamily.fontFamily,
                              fontSize: ManagerFontSize.s12,
                              color: ManagerColors.mutedText,
                            ),
                          ),
                          const SizedBox(height: ManagerHeight.h4),
                          Text(
                            controller.patientData.contactNumber ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: ManagerFontFamily.fontFamily,
                              fontSize: ManagerFontSize.s14,
                              fontWeight: FontWeight.w700,
                              color: ManagerColors.mintText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
    );
  }

  Widget _recordsHeader() {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: ManagerWidth.w22,
        top: ManagerHeight.h16,
        bottom: ManagerHeight.h6,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.folder_shared_outlined,
            size: ManagerIconSize.s18,
            color: ManagerColors.mintPrimary,
          ),
          const SizedBox(width: ManagerWidth.w8),
          Text(
            ManagerStrings.patientRecords,
            style: TextStyle(
              fontFamily: ManagerFontFamily.fontFamily,
              fontSize: ManagerFontSize.s16,
              fontWeight: FontWeight.w900,
              color: ManagerColors.mintInk,
            ),
          ),
        ],
      ),
    );
  }

  Widget _recordsBody(ProfileRecordsInfoController controller) {
    if (controller.isRecordLoading) {
      return const GlassCard(
        margin: EdgeInsets.symmetric(
          horizontal: ManagerWidth.w20,
          vertical: ManagerHeight.h7,
        ),
        padding: EdgeInsets.symmetric(vertical: ManagerHeight.h30),
        child: Center(
          child: SizedBox(
            width: ManagerIconSize.s30,
            height: ManagerIconSize.s30,
            child: CircularProgressIndicator(
              strokeWidth: ManagerWidth.w2,
              color: ManagerColors.mintPrimary,
            ),
          ),
        ),
      );
    }

    if (controller.recordsError != null) {
      return GlassCard(
        margin: const EdgeInsets.symmetric(
          horizontal: ManagerWidth.w20,
          vertical: ManagerHeight.h7,
        ),
        padding: const EdgeInsets.all(ManagerWidth.w16),
        child: _cardError(controller.recordsError!, controller.getPatientRecords),
      );
    }

    if (controller.records.isEmpty) {
      return GlassCard(
        margin: const EdgeInsets.symmetric(
          horizontal: ManagerWidth.w20,
          vertical: ManagerHeight.h7,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: ManagerWidth.w16,
          vertical: ManagerHeight.h30,
        ),
        child: Column(
          children: [
            const Icon(
              Icons.description_outlined,
              size: ManagerIconSize.s50,
              color: ManagerColors.mintPrimary,
            ),
            const SizedBox(height: ManagerHeight.h12),
            Text(
              ManagerStrings.noRecordsYet,
              style: TextStyle(
                fontFamily: ManagerFontFamily.fontFamily,
                fontSize: ManagerFontSize.s16,
                fontWeight: FontWeight.w900,
                color: ManagerColors.mintInk,
              ),
            ),
            const SizedBox(height: ManagerHeight.h4),
            Text(
              ManagerStrings.tapRecordHint,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: ManagerFontFamily.fontFamily,
                fontSize: ManagerFontSize.s12,
                color: ManagerColors.mutedText,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: controller.records
          .map((record) => _recordCard(record))
          .toList(),
    );
  }

  Widget _cardError(String message, Future<void> Function() onRetry) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.cloud_off_outlined,
          size: ManagerIconSize.s40,
          color: ManagerColors.mintPrimary,
        ),
        const SizedBox(height: ManagerHeight.h10),
        Text(
          message,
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
          onPressed: onRetry,
        ),
      ],
    );
  }

  Widget _recordCard(PatientRecordsModel record) {
    final String firstImage = (record.imageUrls != null &&
            record.imageUrls!.isNotEmpty)
        ? record.imageUrls!.first.toString()
        : '';

    return GlassCard(
      margin: const EdgeInsets.symmetric(
        horizontal: ManagerWidth.w20,
        vertical: ManagerHeight.h7,
      ),
      padding: const EdgeInsets.all(ManagerWidth.w12),
      onTap: () => Get.dialog(
        recordDetailsDialog(
          diseaseName: record.diseaseName ?? '',
          description: record.description ?? '',
          doctorName: record.doctorName ?? '',
          reportDate: _formatDate(record.reportDate),
          medicineNames: record.medicineNames ?? '',
          recordFor: record.recordFor ?? '',
          imagePath: firstImage,
        ),
      ),
      child: Row(
        children: [
          _recordThumb(firstImage),
          const SizedBox(width: ManagerWidth.w12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  record.diseaseName ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s15,
                    fontWeight: FontWeight.w900,
                    color: ManagerColors.mintInk,
                  ),
                ),
                const SizedBox(height: ManagerHeight.h4),
                Text(
                  [record.doctorName, _formatDate(record.reportDate)]
                      .where((part) => (part ?? '').isNotEmpty)
                      .join('  •  '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: ManagerFontFamily.fontFamily,
                    fontSize: ManagerFontSize.s12,
                    color: ManagerColors.mutedText,
                  ),
                ),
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

  Widget _recordThumb(String url) {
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
                url,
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

  Widget _avatar(String url) {
    return Container(
      width: ManagerWidth.w85,
      height: ManagerHeight.h85,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: ManagerColors.mintSurface,
        boxShadow: [
          BoxShadow(
            color: ManagerColors.mintShadow,
            blurRadius: ManagerHeight.h10,
            offset: Offset(ManagerWidth.w0, ManagerHeight.h4),
          ),
        ],
      ),
      child: ClipOval(
        child: url.trim().isEmpty
            ? Image.asset(
                ManagerImages.defaultDoctorImage,
                fit: BoxFit.cover,
              )
            : Image.network(
                url,
                fit: BoxFit.cover,
                cacheWidth: ManagerWidth.w160.toInt(),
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
    if (value is DateTime) {
      return DateFormat('yyyy-MM-dd').format(value);
    }
    final String text = value.toString().trim();
    if (text.isEmpty) return '';
    final DateTime? parsed = DateTime.tryParse(text);
    return parsed == null ? text : DateFormat('yyyy-MM-dd').format(parsed);
  }
}

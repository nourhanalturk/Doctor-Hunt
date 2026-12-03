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
import 'package:tender/core/widgets/main_background.dart';
import 'package:tender/core/widgets/modern_action_button.dart';
import 'package:tender/core/widgets/modern_profile_field.dart';
import 'package:tender/core/widgets/modern_sub_page_header.dart';
import 'package:tender/features/profile/presentation/controller/profile_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      builder: (controller) {
        return AppScaffold(
          body: ListView(
            padding: const EdgeInsets.only(bottom: ManagerHeight.h30),
            children: [
              ModernSubPageHeader(
                title: ManagerStrings.profile,
                subtitle: ManagerStrings.updateYourProfile,
                onBack: controller.onBack,
                trailing: controller.isSaving
                    ? const SizedBox(
                        width: ManagerIconSize.s20,
                        height: ManagerIconSize.s20,
                        child: CircularProgressIndicator(
                          strokeWidth: ManagerWidth.w2,
                          color: ManagerColors.mintPrimary,
                        ),
                      )
                    : null,
              ),
              const SizedBox(height: ManagerHeight.h22),
              _photoCard(controller),
              _sectionTitle(),
              GlassCard(
                margin: const EdgeInsets.symmetric(
                  horizontal: ManagerWidth.w20,
                  vertical: ManagerHeight.h7,
                ),
                padding: const EdgeInsets.all(ManagerWidth.w16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ModernProfileField(
                      label: ManagerStrings.name,
                      controller: controller.nameController,
                      icon: Icons.person_outline_rounded,
                    ),
                    const SizedBox(height: ManagerHeight.h14),
                    ModernProfileField(
                      label: ManagerStrings.contactNumber,
                      controller: controller.contactNumberController,
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: ManagerHeight.h14),
                    ModernProfileField(
                      label: ManagerStrings.dateOfBirth,
                      controller: controller.dateOfBirthController,
                      icon: Icons.calendar_today_outlined,
                      suffix: IconButton(
                        onPressed: controller.selectDate,
                        icon: const Icon(
                          Icons.edit_calendar_outlined,
                          size: ManagerIconSize.s18,
                          color: ManagerColors.mintPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: ManagerHeight.h14),
                    ModernProfileField(
                      label: ManagerStrings.location,
                      controller: controller.locationController,
                      icon: Icons.place_outlined,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: ManagerWidth.w20,
                  vertical: ManagerHeight.h16,
                ),
                child: ModernActionButton(
                  label: ManagerStrings.saveChanges,
                  icon: Icons.check_rounded,
                  isLoading: controller.isSaving,
                  enabled: !controller.isUploadingImage,
                  onPressed: controller.saveProfile,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _sectionTitle() {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: ManagerWidth.w22,
        top: ManagerHeight.h16,
        bottom: ManagerHeight.h6,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.badge_outlined,
            size: ManagerIconSize.s18,
            color: ManagerColors.mintPrimary,
          ),
          const SizedBox(width: ManagerWidth.w8),
          Text(
            ManagerStrings.personalInformation,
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

  Widget _photoCard(ProfileController controller) {
    return GlassCard(
      margin: const EdgeInsets.symmetric(
        horizontal: ManagerWidth.w20,
        vertical: ManagerHeight.h7,
      ),
      padding: const EdgeInsets.all(ManagerWidth.w16),
      child: Column(
        children: [
          InkWell(
            onTap: controller.pickImage,
            borderRadius: BorderRadius.circular(ManagerRadius.r999),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: ManagerWidth.w110,
                  height: ManagerWidth.w110,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: ManagerColors.mintSurface,
                  ),
                  child: ClipOval(
                    child: SizedBox.expand(
                      child: _profileImage(controller.imageUrl),
                    ),
                  ),
                ),
                PositionedDirectional(
                  end: ManagerWidth.w0,
                  bottom: ManagerWidth.w0,
                  child: Container(
                    width: ManagerWidth.w35,
                    height: ManagerWidth.w35,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: ManagerColors.mintPrimary,
                      boxShadow: [
                        BoxShadow(
                          color: ManagerColors.mintShadowStrong,
                          blurRadius: ManagerHeight.h8,
                          offset: Offset(
                            ManagerWidth.w0,
                            ManagerHeight.h4,
                          ),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      size: ManagerIconSize.s18,
                      color: ManagerColors.white,
                    ),
                  ),
                ),
                if (controller.isUploadingImage)
                  Positioned.fill(
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: ManagerColors.mintShadow,
                      ),
                      child: const Center(
                        child: SizedBox(
                          width: ManagerIconSize.s30,
                          height: ManagerIconSize.s30,
                          child: CircularProgressIndicator(
                            strokeWidth: ManagerWidth.w2,
                            color: ManagerColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: ManagerHeight.h12),
          Text(
            ManagerStrings.profilePhoto,
            style: TextStyle(
              fontFamily: ManagerFontFamily.fontFamily,
              fontSize: ManagerFontSize.s16,
              fontWeight: FontWeight.w900,
              color: ManagerColors.mintInk,
            ),
          ),
          const SizedBox(height: ManagerHeight.h4),
          Text(
            controller.isUploadingImage
                ? ManagerStrings.uploadingImage
                : ManagerStrings.changePhoto,
            style: TextStyle(
              fontFamily: ManagerFontFamily.fontFamily,
              fontSize: ManagerFontSize.s13,
              color: ManagerColors.mintPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileImage(String url) {
    if (url.isEmpty) {
      return Image.asset(
        ManagerImages.defaultDoctorImage,
        fit: BoxFit.cover,
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      cacheWidth: ManagerWidth.w240.toInt(),
      errorBuilder: (_, __, ___) => Image.asset(
        ManagerImages.defaultDoctorImage,
        fit: BoxFit.cover,
      ),
    );
  }
}

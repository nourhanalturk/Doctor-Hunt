import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_fonts.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icon_size.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/favorite_doctor_card.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/main_background.dart';
import 'package:tender/core/widgets/modern_action_button.dart';
import 'package:tender/core/widgets/modern_care_header.dart';
import 'package:tender/core/widgets/modern_empty_state.dart';
import 'package:tender/core/widgets/modern_my_doctor_card.dart';
import 'package:tender/features/my_doctors/presentation/controller/my_doctors_controller.dart';

class MyDoctorsView extends StatelessWidget {
  const MyDoctorsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyDoctorsController>(
      builder: (controller) {
        return RefreshIndicator(
          onRefresh: controller.loadMyDoctors,
          child: AppScaffold(
            body: ListView(
              padding: const EdgeInsets.only(bottom: ManagerHeight.h100),
              children: [
                ModernCareHeader(
                  icon: Icons.people_alt_outlined,
                  title: ManagerStrings.myDoctors,
                  subtitle: ManagerStrings.myDoctorsSubtitle,
                  countLabel:
                      '${controller.data.length} ${ManagerStrings.doctors}',
                ),
                const SizedBox(height: ManagerHeight.h28),
                if (controller.isLoading) _doctorGrid(
                  count: 4,
                  itemBuilder: (_, __) => favoriteDoctorShimmer(),
                ),
                if (!controller.isLoading && controller.errorMessage != null)
                  _errorCard(controller),
                if (!controller.isLoading &&
                    controller.errorMessage == null &&
                    controller.data.isEmpty)
                  modernEmptyState(
                    icon: Icons.people_outline_rounded,
                    title: ManagerStrings.noMyDoctors,
                    subtitle: ManagerStrings.myDoctorsSubtitle,
                    buttonText: ManagerStrings.searchDoctors,
                    onPressed: controller.goToHome,
                  ),
                if (!controller.isLoading &&
                    controller.errorMessage == null &&
                    controller.data.isNotEmpty)
                  _doctorGrid(
                    count: controller.data.length,
                    itemBuilder: (_, index) {
                      final model = controller.data[index];
                      return modernMyDoctorCard(
                        name: model.doctorName,
                        imageUrl: model.image,
                        onTap: () => controller.openDoctorDetails(
                          model.doctorId,
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _doctorGrid({
    required int count,
    required IndexedWidgetBuilder itemBuilder,
  }) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: ManagerWidth.w12),
      itemCount: count,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: ManagerWidth.w8,
        mainAxisSpacing: ManagerHeight.h8,
        mainAxisExtent: ManagerHeight.h200,
      ),
      itemBuilder: itemBuilder,
    );
  }

  Widget _errorCard(MyDoctorsController controller) {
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
}

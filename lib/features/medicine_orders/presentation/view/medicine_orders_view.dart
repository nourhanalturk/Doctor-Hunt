import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/main_background.dart';
import 'package:tender/core/widgets/modern_care_header.dart';
import 'package:tender/core/widgets/modern_empty_state.dart';
import 'package:tender/core/widgets/modern_text_field.dart';
import 'package:tender/features/medicine_orders/presentation/controller/medicine_orders_controller.dart';
import 'package:tender/features/medicine_orders/presentation/view/widgets/medicine_item.dart';

class MedicineOrdersView extends StatelessWidget {
  const MedicineOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MedicineOrdersController>(
      builder: (controller) {
        return AppScaffold(
          body: ListView(
            padding: const EdgeInsets.only(bottom: ManagerHeight.h100),
            children: [
              ModernCareHeader(
                icon: Icons.medical_services_outlined,
                title: ManagerStrings.medicinesOrders,
                subtitle: ManagerStrings.medicineOrdersSubtitle,
                countLabel:
                    '${controller.visibleItems.length} ${ManagerStrings.medicinesOrders}',
              ),
              const SizedBox(height: ManagerHeight.h24),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: ManagerWidth.w20,
                ),
                child: ModernTextField(
                  controller: controller.search,
                  label: ManagerStrings.search,
                  icon: Icons.search_rounded,
                  onChanged: controller.onSearchChanged,
                  suffix: controller.query.isEmpty
                      ? null
                      : IconButton(
                          onPressed: controller.clearSearch,
                          icon: const Icon(Icons.close_rounded),
                          color: ManagerColors.mintPrimary,
                        ),
                ),
              ),
              const SizedBox(height: ManagerHeight.h16),
              if (controller.visibleItems.isEmpty)
                modernEmptyState(
                  icon: Icons.search_off_rounded,
                  title: ManagerStrings.noSearchResults,
                  subtitle: ManagerStrings.medicineOrdersSubtitle,
                  buttonText: ManagerStrings.clearSearch,
                  buttonIcon: Icons.close_rounded,
                  onPressed: controller.clearSearch,
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: ManagerWidth.w12,
                  ),
                  itemCount: controller.visibleItems.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: ManagerWidth.w8,
                    mainAxisSpacing: ManagerHeight.h8,
                    mainAxisExtent: ManagerHeight.h200,
                  ),
                  itemBuilder: (_, index) {
                    final model = controller.visibleItems[index];
                    return medicineItem(
                      title: model.title ?? '',
                      imagePath: model.imagePath ?? '',
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}

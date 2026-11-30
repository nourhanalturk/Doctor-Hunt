import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_images.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/features/medicine_orders/model/medicine_item_model.dart';

class MedicineOrdersController extends GetxController {
  final TextEditingController search = TextEditingController();

  final List<MedicineItemModel> items = [
    MedicineItemModel(
      title: ManagerStrings.guideToMedicine,
      imagePath: ManagerImages.guidOrders,
    ),
    MedicineItemModel(
      title: ManagerStrings.prescriptionRelatedIssues,
      imagePath: ManagerImages.prescriptionIssues,
    ),
    MedicineItemModel(
      title: ManagerStrings.orderStatus,
      imagePath: ManagerImages.orderStatus,
    ),
    MedicineItemModel(
      title: ManagerStrings.orderDelivery,
      imagePath: ManagerImages.orderDelivery,
    ),
    MedicineItemModel(
      title: ManagerStrings.paymentsAndRefunds,
      imagePath: ManagerImages.paymentRefunds,
    ),
    MedicineItemModel(
      title: ManagerStrings.orderReturns,
      imagePath: ManagerImages.orderReturns,
    ),
  ];

  String query = '';

  List<MedicineItemModel> get visibleItems {
    final String term = query.trim().toLowerCase();
    if (term.isEmpty) return items;
    return items
        .where((item) => (item.title ?? '').toLowerCase().contains(term))
        .toList();
  }

  void onSearchChanged(String value) {
    query = value;
    update();
  }

  void clearSearch() {
    search.clear();
    query = '';
    update();
  }

  void onBack() => Get.back();

  @override
  void onClose() {
    search.dispose();
    super.onClose();
  }
}

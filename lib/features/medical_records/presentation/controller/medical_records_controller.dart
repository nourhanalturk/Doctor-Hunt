import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_state_render_dialog/flutter_state_render_dialog.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/routes/routes.dart';
import 'package:tender/core/storage/local/app_settings_prefs.dart';
import 'package:tender/features/medical_records/data/request/add_medical_record_request.dart';
import 'package:tender/features/medical_records/domain/usecase/add_medical_record_usecase.dart';
import 'package:tender/features/medical_records/domain/usecase/upload_record_image_usecase.dart';
import 'package:tender/features/profile_records_info/domain/di/di.dart' as records_di;
import 'package:tender/features/profile_records_info/domain/model/patient_records_model.dart';
import 'package:tender/features/profile_records_info/domain/usecase/get_current_user_id_usecase.dart'
    as records_user;
import 'package:tender/features/profile_records_info/domain/usecase/get_patient_records_usecase.dart'
    as records_use;

class MedicalRecordsController extends GetxController {
  final AppSettingsPrefs prefs = instance<AppSettingsPrefs>();

  List<PatientRecordsModel> medicalRecords = [];
  bool isLoading = false;
  String? errorMessage;

  final TextEditingController patientNameController = TextEditingController();
  final TextEditingController diseaseNameController = TextEditingController();
  final TextEditingController description = TextEditingController();
  final TextEditingController doctorName = TextEditingController();
  final TextEditingController medicineNames = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  final List<String> imageUrl = [];
  final List<XFile> selectedImage = [];

  String patientName = '';
  int selectedRecordIndex = 0;

  bool isUploadingImage = false;
  String? uploadError;
  bool isSaving = false;

  void changeSelectedRecordType(int index) {
    selectedRecordIndex = index;
    update();
  }

  void changePatientName() {
    patientName = patientNameController.text.trim();
    update();
  }

  Future<void> retry() => loadRecords();

  void onBack() => Get.back();

  Future<void> loadRecords() async {
    if (isLoading) return;

    isLoading = true;
    errorMessage = null;
    update();

    records_di.initPatientRecordsData();

    final userIdResult =
        await instance<records_user.GetCurrentUserIdUseCase>().execute();
    final String? userId = userIdResult.fold(
      (failure) => null,
      (id) => id,
    );

    if (userId == null || userId.isEmpty) {
      errorMessage = ManagerStrings.pleaseLoginFirst;
      isLoading = false;
      update();
      return;
    }

    final result = await instance<records_use.GetPatientRecordsUseCase>().execute(
      userId,
    );
    result.fold(
      (failure) {
        errorMessage = failure.message;
        medicalRecords = [];
      },
      (value) {
        errorMessage = null;
        medicalRecords = value;
      },
    );

    isLoading = false;
    update();
  }

  Future<void> onTakePhotoPressed(int index) async {
    await _pickAndUpload(
      ImageSource.camera,
      navigateToAddRecord: index == 0,
    );
  }

  Future<void> onUploadFromGalleryPressed({
    bool navigateToAddRecord = false,
  }) async {
    await _pickAndUpload(
      ImageSource.gallery,
      navigateToAddRecord: navigateToAddRecord,
    );
  }

  Future<void> _pickAndUpload(
    ImageSource source, {
    required bool navigateToAddRecord,
  }) async {
    uploadError = null;
    update();

    final XFile? image = await ImagePicker().pickImage(source: source);
    if (image == null) return; // cancelled by the user

    final bool uploaded = await uploadImage(File(image.path));
    if (!uploaded) return;

    selectedImage.add(image);
    if (navigateToAddRecord) {
      Get.toNamed(Routes.addRecord);
    }
  }

  /// Kept for the old bottom-sheet caller. File picking needs a package this
  /// app does not depend on, so the option is no longer offered in the UI.
  void onUploadFilePressed() {}

  Future<bool> uploadImage(File image) async {
    if (isUploadingImage) return false;

    isUploadingImage = true;
    uploadError = null;
    update();

    final result = await instance<UploadRecordImageUseCase>().execute(image);
    bool uploaded = false;
    result.fold(
      (failure) {
        uploadError = failure.message;
      },
      (uploadedImage) {
        imageUrl.add(uploadedImage.url);
        uploaded = true;
      },
    );

    isUploadingImage = false;
    update();
    return uploaded;
  }

  Future<void> addRecord() async {
    if (isSaving) return;

    final String disease = diseaseNameController.text.trim();
    final String date = dateController.text.trim();
    if (disease.isEmpty || date.isEmpty) {
      errorMessage = ManagerStrings.recordFieldsRequired;
      update();
      return;
    }

    isSaving = true;
    errorMessage = null;
    update();

    final String recordFor = patientNameController.text.trim().isEmpty
        ? prefs.getPatientName()
        : patientNameController.text.trim();

    final result = await instance<AddMedicalRecordUseCase>().execute(
      AddMedicalRecordRequest(
        recordFor: recordFor,
        diseaseName: disease,
        description: description.text.trim(),
        doctorName: doctorName.text.trim(),
        medicineNames: medicineNames.text.trim(),
        reportDate: convertDateToPostgresFormat(date),
        imageUrls: imageUrl,
      ),
    );

    result.fold(
      (failure) {
        errorMessage = failure.message;
        isSaving = false;
        update();
      },
      (_) {
        isSaving = false;
        imageUrl.clear();
        selectedImage.clear();
        _clearForm();
        update();
        _showSuccess();
      },
    );
  }

  void _clearForm() {
    diseaseNameController.clear();
    description.clear();
    doctorName.clear();
    medicineNames.clear();
    dateController.clear();
  }

  void _showSuccess() {
    final BuildContext? context = Get.context;
    if (context == null) {
      _finishRecordSave();
      return;
    }

    // Navigator-based dialog avoids GetX snackbars' invalid Overlay ancestor.
    dialogRender(
      context: context,
      stateRenderType: StateRenderType.popUpSuccessState,
      message: ManagerStrings.yourRecordSuccessfullyAdded,
      title: '',
      retryAction: _finishRecordSave,
    );
  }

  Future<void> _finishRecordSave() async {
    await loadRecords();
    Get.toNamed(Routes.mainHome);
  }

  String convertDateToPostgresFormat(String input) {
    final parts = input.split('/');
    if (parts.length != 3) return input;

    final day = parts[0].padLeft(2, '0');
    final month = parts[1].padLeft(2, '0');
    final year = parts[2];
    return '$year-$month-$day';
  }

  @override
  void onInit() {
    records_di.initPatientRecordsData();
    patientName = prefs.getPatientName();
    patientNameController.text = patientName;
    loadRecords();
    super.onInit();
  }

  @override
  void onClose() {
    patientNameController.dispose();
    diseaseNameController.dispose();
    description.dispose();
    doctorName.dispose();
    medicineNames.dispose();
    dateController.dispose();
    super.onClose();
  }
}

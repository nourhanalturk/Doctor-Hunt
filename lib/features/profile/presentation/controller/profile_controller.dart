import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_state_render_dialog/flutter_state_render_dialog.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/routes/routes.dart';
import 'package:tender/core/storage/local/app_settings_prefs.dart';
import 'package:tender/features/profile/data/request/profile_request.dart';
import 'package:tender/features/profile/data/request/update_patient_request.dart';
import 'package:tender/features/profile/data/request/upload_profile_image_request.dart';
import 'package:tender/features/profile/domain/di/di.dart';
import 'package:tender/features/profile/domain/usecase/get_current_user_id_usecase.dart';
import 'package:tender/features/profile/domain/usecase/profile_usecase.dart';
import 'package:tender/features/profile/domain/usecase/update_patient_usecase.dart';
import 'package:tender/features/profile/domain/usecase/upload_profile_image_usecase.dart';

class ProfileController extends GetxController {
  static const int _minBirthYear = 1900;
  static const int _defaultBirthYear = 2000;
  static const int _minPhoneDigits = 7;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();
  final TextEditingController dateOfBirthController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  final AppSettingsPrefs prefs = instance<AppSettingsPrefs>();

  DateTime? pickedDate;
  String imageUrl = '';
  XFile? selectedImage;
  bool isUploadingImage = false;
  bool isSaving = false;

  /// True only after a successful upload, so saving a new photo alone is a
  /// valid action without retyping the rest of the form.
  bool hasImageChanged = false;
  bool formEdited = false;

  bool get isImageOnlyUpdate => hasImageChanged && !formEdited;

  void _markFormEdited() {
    formEdited = true;
  }

  void _showError(String message) {
    if (Get.context == null) {
      Get.snackbar(
        ManagerStrings.tryAgain,
        message,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }
    dialogRender(
      context: Get.context!,
      stateRenderType: StateRenderType.popUpErrorState,
      message: message,
      title: '',
    );
  }

  void onBack() {
    if (isSaving || isUploadingImage) return;
    Get.back();
    disposeProfile();
  }

  void selectDate() async {
    final BuildContext? context = Get.context;
    if (context == null) return;

    final DateTime initial = pickedDate ??
        DateTime.tryParse(dateOfBirthController.text.trim()) ??
        DateTime(_defaultBirthYear);

    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(_minBirthYear),
      lastDate: DateTime.now(),
    );
    if (date == null) return;

    pickedDate = date;
    dateOfBirthController.text = DateFormat('yyyy-MM-dd').format(date);
    update();
  }

  Future<void> pickImage() async {
    if (isUploadingImage) return;

    final XFile? image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (image == null) return;

    isUploadingImage = true;
    update();

    try {
      final result = await instance<UploadProfileImageUseCase>().execute(
        UploadProfileImageRequest(
          image: File(image.path),
          currentImageUrl: imageUrl,
        ),
      );

      result.fold(
        (failure) => _showError(failure.message),
        (uploaded) {
          imageUrl = uploaded.url;
          selectedImage = image;
          hasImageChanged = true;
        },
      );
    } catch (_) {
      _showError(ManagerStrings.uploadFailed);
    } finally {
      isUploadingImage = false;
      update();
    }
  }

  bool _validate() {
    // A photo-only change is complete on its own; the remaining patient data
    // is left untouched by UpdatePatientRequest.toJson().
    if (isImageOnlyUpdate) return true;

    final String name = nameController.text.trim();
    if (name.isEmpty) {
      _showError(ManagerStrings.patientNameRequired);
      return false;
    }

    final String phone = contactNumberController.text.trim();
    if (phone.isEmpty) {
      _showError(ManagerStrings.contactNumberRequired);
      return false;
    }
    if (phone.replaceAll(RegExp(r'\D'), '').length < _minPhoneDigits) {
      _showError(ManagerStrings.invalidContactNumber);
      return false;
    }

    final DateTime? date =
        pickedDate ?? DateTime.tryParse(dateOfBirthController.text.trim());
    if (date == null) {
      _showError(ManagerStrings.selectDateOfBirth);
      return false;
    }
    pickedDate = date;
    return true;
  }

  Future<String?> _getUserId() async {
    final result = await instance<GetCurrentUserIdUseCase>().execute();
    return result.fold(
      (failure) {
        _showError(failure.message);
        return null;
      },
      (id) => id,
    );
  }

  Future<void> saveProfile() async {
    if (isSaving) return;
    if (!_validate()) return;

    isSaving = true;
    update();

    final String? userId = await _getUserId();
    if (userId == null) {
      isSaving = false;
      update();
      return;
    }

    if (!isImageOnlyUpdate) {
      final profileResult = await instance<ProfileUsecase>().execute(
        ProfileRequest(
          userId: userId,
          imageUrl: imageUrl,
          name: nameController.text.trim(),
          contactNumber: contactNumberController.text.trim(),
          location: locationController.text.trim(),
          dateOfBirth: pickedDate!,
        ),
      );

      final bool profileSaved = profileResult.fold(
        (failure) {
          _showError(failure.message);
          return false;
        },
        (_) => true,
      );
      if (!profileSaved) {
        isSaving = false;
        update();
        return;
      }
    }

    final patientResult = await instance<UpdatePatientUseCase>().execute(
      UpdatePatientRequest(
        patientId: userId,
        name: nameController.text.trim(),
        contactNumber: contactNumberController.text.trim(),
        imageUrl: imageUrl,
      ),
    );

    final bool patientSaved = patientResult.fold(
      (failure) {
        _showError(failure.message);
        return false;
      },
      (_) => true,
    );
    if (!patientSaved) {
      isSaving = false;
      update();
      return;
    }

    if (nameController.text.trim().isNotEmpty) {
      await prefs.setPatientName(nameController.text.trim());
    }
    if (imageUrl.trim().isNotEmpty) {
      await prefs.setUserImage(imagePath: imageUrl);
    }
    isSaving = false;
    update();

    _showSuccess();
  }

  void _showSuccess() {
    final BuildContext? context = Get.context;
    if (context == null) {
      _finishProfileSave();
      return;
    }

    // A dialog goes through Navigator instead of GetX's overlayContext, which
    // is not a valid Overlay ancestor on current Flutter versions.
    dialogRender(
      context: context,
      stateRenderType: StateRenderType.popUpSuccessState,
      message: ManagerStrings.updatedSuccessfully,
      title: '',
      retryAction: isImageOnlyUpdate ? _stayOnProfile : _finishProfileSave,
    );
  }

  /// Photo-only saves keep the user on the profile so the new image is visible.
  void _stayOnProfile() {
    Get.back();
    hasImageChanged = false;
    formEdited = false;
    update();
  }

  void _finishProfileSave() {
    Get.offAllNamed(Routes.mainHome);
    disposeProfile();
  }

  @override
  void onInit() {
    imageUrl = prefs.getUserImage();
    nameController.text = prefs.getPatientName();

    nameController.addListener(_markFormEdited);
    contactNumberController.addListener(_markFormEdited);
    dateOfBirthController.addListener(_markFormEdited);
    locationController.addListener(_markFormEdited);
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    contactNumberController.dispose();
    dateOfBirthController.dispose();
    locationController.dispose();
    selectedImage = null;
    super.onClose();
  }
}

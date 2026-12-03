import 'package:get/get.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/storage/local/app_settings_prefs.dart';
import 'package:tender/features/profile_records_info/domain/di/di.dart';
import 'package:tender/features/profile_records_info/domain/model/patient_model.dart';
import 'package:tender/features/profile_records_info/domain/model/patient_records_model.dart';
import 'package:tender/features/profile_records_info/domain/usecase/get_current_user_id_usecase.dart';
import 'package:tender/features/profile_records_info/domain/usecase/get_patient_info_usecase.dart';
import 'package:tender/features/profile_records_info/domain/usecase/get_patient_records_usecase.dart';

class ProfileRecordsInfoController extends GetxController {
  final AppSettingsPrefs prefs = instance<AppSettingsPrefs>();

  String userId = '';
  PatientModel patientData =
      PatientModel(fullName: '', contactNumber: '', image: '');

  bool isInfoLoading = true;
  String? infoError;

  bool isRecordLoading = true;
  String? recordsError;
  List<PatientRecordsModel> records = [];

  /// The image saved by the profile screen is authoritative locally. Only
  /// fall back to the remote row when nothing has been saved on this device.
  String get patientImage {
    final String localImage = prefs.getUserImage();
    return localImage.trim().isNotEmpty
        ? localImage
        : (patientData.image ?? '');
  }

  void onBack() {
    Get.back();
    disposeProfileRecordsInfo();
  }

  Future<void> retry() => _initialize();

  Future<void> getUserInfo() async {
    isInfoLoading = true;
    infoError = null;
    update();

    final result = await instance<GetPatientInfoUseCase>().execute(userId);
    result.fold(
      (error) {
        infoError = error.message;
        isInfoLoading = false;
        update();
      },
      (value) {
        patientData = value;
        isInfoLoading = false;
        // Do not push the server copy back into prefs here: a freshly saved
        // profile photo lives in prefs first, and the remote row can lag
        // behind. Overwriting it would make Home/Profile show the old image.
        update();
      },
    );
  }

  Future<void> getPatientRecords() async {
    isRecordLoading = true;
    recordsError = null;
    update();

    final result = await instance<GetPatientRecordsUseCase>().execute(userId);
    result.fold(
      (error) {
        recordsError = error.message;
        isRecordLoading = false;
        update();
      },
      (value) {
        records = value;
        isRecordLoading = false;
        update();
      },
    );
  }

  Future<void> _initialize() async {
    isInfoLoading = true;
    isRecordLoading = true;
    infoError = null;
    recordsError = null;
    update();

    final userIdResult = await instance<GetCurrentUserIdUseCase>().execute();
    userId = userIdResult.fold(
      (error) => '',
      (id) => id,
    );

    if (userId.isEmpty) {
      infoError = ManagerStrings.pleaseLoginFirst;
      recordsError = ManagerStrings.pleaseLoginFirst;
      isInfoLoading = false;
      isRecordLoading = false;
      update();
      return;
    }

    await Future.wait([getUserInfo(), getPatientRecords()]);
  }

  @override
  void onInit() {
    super.onInit();
    _initialize();
  }
}

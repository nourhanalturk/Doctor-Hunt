import 'package:get/get.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/cache/app_cache.dart';
import 'package:tender/core/routes/routes.dart';
import 'package:tender/features/my_doctors/domain/model/my_doctors_model.dart';
import 'package:tender/features/my_doctors/domain/usecase/get_my_doctors_details_usecase.dart';
import 'package:tender/features/my_doctors/domain/usecase/get_my_doctors_usecase.dart';

class MyDoctorsController extends GetxController {
  List<int> doctorIds = [];
  List<MyDoctorsModel> data = [];

  bool isLoading = false;
  String? errorMessage;

  /// Kept for callers that used the old name.
  Future<void> getMyDoctors() => loadMyDoctors();

  Future<void> retry() => loadMyDoctors();

  Future<void> loadMyDoctors() async {
    if (isLoading) return;

    isLoading = true;
    errorMessage = null;
    update();

    final idsResult = await instance<GetMyDoctorsUseCase>().execute();
    String? idsError;
    final List<int> ids = idsResult.fold(
      (failure) {
        idsError = failure.message;
        return <int>[];
      },
      (value) => value,
    );

    if (idsError != null) {
      errorMessage = idsError;
      isLoading = false;
      update();
      return;
    }

    doctorIds = ids;
    if (ids.isEmpty) {
      data = [];
      isLoading = false;
      update();
      return;
    }

    await getDoctorDetails(ids);
  }

  Future<void> getDoctorDetails([List<int>? ids]) async {
    final List<int> targetIds = ids ?? doctorIds;
    if (targetIds.isEmpty) {
      data = [];
      isLoading = false;
      update();
      return;
    }

    final result =
        await instance<GetMyDoctorsDetailsUseCase>().execute(targetIds);
    result.fold(
      (failure) {
        errorMessage = failure.message;
        data = [];
      },
      (value) {
        errorMessage = null;
        data = value;
      },
    );

    isLoading = false;
    update();
  }

  void openDoctorDetails(int doctorId) {
    if (doctorId <= 0) return;
    CacheData.setDoctorDetailsId(value: doctorId);
    Get.toNamed(Routes.doctorDetails);
  }

  void goToHome() => Get.toNamed(Routes.home);
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_state_render_dialog/flutter_state_render_dialog.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:tender/config/constants/hive_constants.dart';
import 'package:tender/config/di/di.dart';
import 'package:tender/core/cache/app_cache.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_images.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/routes/routes.dart';
import 'package:tender/core/service/notifications_service.dart';
import 'package:tender/core/storage/local/app_settings_prefs.dart';
import 'package:tender/features/home/domain/usecase/get_patient_full_name_usecase.dart';
import 'package:tender/features/home/domain/usecase/home_usecase.dart';
import 'package:tender/features/home/domain/usecase/sign_out_usecase.dart';
import 'package:tender/features/main_container/presentation/controller/main_container_controller.dart';
import '../../../../core/enums/section_enum.dart';
import '../../../../core/error_handler/failure.dart';
import '../../../../core/error_handler/server_failure.dart';
import '../../../doctor_details/domain/di/di.dart';
import '../../domain/model/categories_model.dart';
import '../../domain/model/home_data_model.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class HomeController extends GetxController {
  TextEditingController searchController = TextEditingController();
  AppSettingsPrefs prefs = instance<AppSettingsPrefs>();
  String userName = '';
  String userImage = '';

  onSearchButtonClearPressed() {
    searchController.text = '';
  }

  /// The sliding menu belongs to MainContainerView; this guard keeps the
  /// standalone home route safe when that container is not registered.
  void toggleMenu() {
    if (!Get.isRegistered<MainContainerController>()) return;
    Get.find<MainContainerController>().toggleMenu();
  }

  List<CategoriesModel> categories = [
    CategoriesModel(
      firstColor: ManagerColors.blue,
      secondColor: ManagerColors.purple,
      icon: ManagerImages.dentalIcon,
      onTap: () {},
    ),
    CategoriesModel(
      firstColor: ManagerColors.primaryColor,
      secondColor: ManagerColors.white,
      icon: ManagerImages.heartIcon,
      onTap: () {},
    ),
    CategoriesModel(
      firstColor: ManagerColors.orange,
      secondColor: ManagerColors.lightOrange,
      icon: ManagerImages.eyeIcon,
      onTap: () {},
    ),
    CategoriesModel(
      firstColor: ManagerColors.darkOrange,
      secondColor: ManagerColors.lightOrange,
      icon: ManagerImages.heartIcon,
      onTap: () {},
    ),
  ];
  List<HomeModel> homeSections = [];
  String errorMessage = '';
  bool isLoading = true;

  Box get _homeBox => Hive.box(HiveConstants.homeBox);

  List<HomeModel> _readCachedHomeSections() {
    final cached = _homeBox.get(HiveConstants.homeSectionsKey);
    if (cached is List) {
      return cached.whereType<HomeModel>().toList();
    }
    return <HomeModel>[];
  }

  Future<void> _cacheHomeSections(List<HomeModel> sections) async {
    await _homeBox.put(HiveConstants.homeSectionsKey, sections);
  }

  homeRequest() async {
    refreshUserImage();
    isLoading = true;
    errorMessage = '';
    update();
    HomeUsecase useCase = instance<HomeUsecase>();
    (await useCase.execute()).fold(
      (l) async {
        if (l.message.contains(ManagerStrings.authException) ||
            l.message.contains(ManagerStrings.refreshFailed) ||
            l.message.contains(ManagerStrings.tokenExpired)) {
          isLoading = false;
          update();
          dialogRender(
            context: Get.context!,
            stateRenderType: StateRenderType.popUpErrorState,
            message: l.message,
            title: ManagerStrings.sessionFinished,
          );
          await instance<SignOutUseCase>().execute();
          Get.offAllNamed(Routes.login);
          return;
        }

        final cachedSections = _readCachedHomeSections();
        if (cachedSections.isNotEmpty) {
          filterSections(cachedSections);
          errorMessage = '';
          isLoading = false;
          update();
          return;
        }

        isLoading = false;
        errorMessage = _mapFailureToMessage(l);
        homeSections.clear();
        popularDoctors.clear();
        liveDoctors.clear();
        featuredDoctors.clear();
        update();
        dialogRender(
          context: Get.context!,
          stateRenderType: StateRenderType.popUpErrorState,
          message: l.message,
          title: '',
        );
      },
      (sections) async {
        filterSections(sections);
        await _cacheHomeSections(sections);
        isLoading = false;
        errorMessage = '';
        update();
      },
    );
  }

  List<HomeModel> popularDoctors = [];
  List<HomeModel> liveDoctors = [];
  List<HomeModel> featuredDoctors = [];

  void filterSections(List<HomeModel> allItems) {
    popularDoctors = allItems
        .where((item) => item.section == SectionType.popular_doctors)
        .toList();
    liveDoctors = allItems
        .where((item) => item.section == SectionType.live_doctors)
        .toList();
    featuredDoctors = allItems
        .where((item) => item.section == SectionType.featured_doctors)
        .toList();
  }

  List<HomeModel> searchDoctors() {
    final String query = searchController.text.trim().toLowerCase();
    final List<HomeModel> all = <HomeModel>[
      ...popularDoctors,
      ...featuredDoctors,
    ];

    if (query.isEmpty) {
      return all;
    }

    final Set<int> seen = <int>{};
    return all.where((doctor) {
      if (!seen.add(doctor.id)) {
        return false;
      }
      return (doctor.name?.toLowerCase() ?? '').contains(query);
    }).toList();
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return '${ManagerStrings.serverError}: ${failure.message}';
    } else if (failure is NetworkAssetBundle) {
      return '${ManagerStrings.networkError}: ${failure.message}';
    } else {
      return '${ManagerStrings.unexpectedError}: ${failure.message}';
    }
  }
  navigateToProfileInfo (){
    Get.toNamed(Routes.profileRecordsInfo);
  }

  navigateToDoctorDetails(int id)async {
    await disposeDoctorDetails();

    CacheData.setDoctorDetailsId(value: id);
    Get.toNamed(Routes.doctorDetails);
  }
  void testNowReminder() async {
    await NotiService().initNotification();

    DateTime now = DateTime.now();
    DateTime scheduledTime = now.add(Duration(minutes: 1));

    print('🕒 Current: $now');
    print('🔔 Scheduled for: $scheduledTime');

    await NotiService().notificationsPlugin.zonedSchedule(
      999,
      '💊 Reminder',
      'You have an appointment test!',
      tz.TZDateTime.from(scheduledTime, tz.local),
      NotiService().notificationDetails(),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle, // ✅
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
  refreshUserImage(){
    userImage =  prefs.getUserImage();
    update();
    fetchPatientFullName();
  }

  Future<void> fetchPatientFullName() async {
    final result = await instance<GetPatientFullNameUseCase>().execute();
    result.fold(
      (_) => userName = prefs.getPatientName() ?? '',
      (fullName) => userName = fullName,
    );
    update();
  }




  @override
  void onInit() {
    super.onInit();

    homeRequest();
    userName = prefs.getPatientName() ?? '';
    userImage =  prefs.getUserImage();
    fetchPatientFullName();
  }
}

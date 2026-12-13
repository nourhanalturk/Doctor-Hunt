import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_state_render_dialog/flutter_state_render_dialog.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:tender/config/constants/hive_constants.dart';
import 'package:get_it/get_it.dart';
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
import 'package:tender/core/extensions/extensions.dart';
import 'package:tender/features/profile_records_info/domain/usecase/get_current_user_id_usecase.dart';
import 'package:tender/features/profile_records_info/domain/usecase/get_patient_records_usecase.dart';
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

  final Set<String> _preferredSpecialtyKeys = <String>{};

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
          await loadPatientConditionPreferences();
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
        await loadPatientConditionPreferences();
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

  static const double _minRecommendedRating = 4.0;
  static const int _maxRecommendedDoctors = 6;

  List<HomeModel> recommendedDoctors() {
    final List<HomeModel> all = <HomeModel>[
      ...popularDoctors,
      ...featuredDoctors,
    ];
    final Set<int> seen = <int>{};
    final List<HomeModel> unique =
        all.where((HomeModel d) => seen.add(d.id)).toList();
    final List<HomeModel> topRated = unique
        .where((HomeModel d) => (d.rating ?? 0) >= _minRecommendedRating)
        .toList();
    final List<HomeModel> conditionMatched =
        unique.where(_doctorMatchesPreferredCondition).toList();
    final Map<int, HomeModel> poolMap = <int, HomeModel>{
      for (final HomeModel d in topRated) d.id: d,
      for (final HomeModel d in conditionMatched) d.id: d,
    };
    final List<HomeModel> pool =
        poolMap.isNotEmpty ? poolMap.values.toList() : unique;
    pool.sort((HomeModel a, HomeModel b) {
      final int aMatch = _doctorMatchesPreferredCondition(a) ? 1 : 0;
      final int bMatch = _doctorMatchesPreferredCondition(b) ? 1 : 0;
      if (aMatch != bMatch) return bMatch.compareTo(aMatch);
      final int aAvailable = a.hasUpcomingAvailability ? 1 : 0;
      final int bAvailable = b.hasUpcomingAvailability ? 1 : 0;
      if (aAvailable != bAvailable) return bAvailable.compareTo(aAvailable);
      final int ratingCompare = (b.rating ?? 0).compareTo(a.rating ?? 0);
      if (ratingCompare != 0) return ratingCompare;
      return (a.name ?? '').compareTo(b.name ?? '');
    });
    if (pool.length > _maxRecommendedDoctors) {
      return pool.take(_maxRecommendedDoctors).toList();
    }
    return pool;
  }

  bool _doctorMatchesPreferredCondition(HomeModel doctor) {
    if (_preferredSpecialtyKeys.isEmpty) return false;
    final String specialty = (doctor.specialty ?? '').normalizeForSearch();
    if (specialty.isEmpty) return false;
    for (final String key in _preferredSpecialtyKeys) {
      final List<String> aliases =
          ManagerStrings.searchSpecialtyAliases[key] ?? const <String>[];
      final bool matches = aliases.any((String alias) {
        final String normalizedAlias = alias.normalizeForSearch();
        return specialty == normalizedAlias ||
            specialty.contains(normalizedAlias);
      });
      if (matches) return true;
    }
    return false;
  }

  Future<void> loadPatientConditionPreferences() async {
    try {
      if (!GetIt.I.isRegistered<GetCurrentUserIdUseCase>() ||
          !GetIt.I.isRegistered<GetPatientRecordsUseCase>()) {
        return;
      }
      final userIdResult = await instance<GetCurrentUserIdUseCase>().execute();
      String? userId;
      userIdResult.fold((_) => userId = null, (id) => userId = id);
      if (userId == null || userId!.isEmpty) return;

      final recordsResult =
          await instance<GetPatientRecordsUseCase>().execute(userId!);
      final Set<String> keys = <String>{};
      recordsResult.fold((_) {}, (records) {
        for (final record in records) {
          final String text =
              '${record.diseaseName ?? ''} ${record.description ?? ''}'
                  .normalizeForSearch();
          if (text.trim().isEmpty) continue;
          ManagerStrings.searchSpecialtyAliases.forEach((key, aliases) {
            final bool matched = aliases.any((String alias) {
              final String normalizedAlias = alias.normalizeForSearch();
              return normalizedAlias.isNotEmpty &&
                  text.contains(normalizedAlias);
            });
            if (matched) keys.add(key);
          });
        }
      });

      _preferredSpecialtyKeys
        ..clear()
        ..addAll(keys);
      if (keys.isNotEmpty) {
        update();
      }
    } catch (_) {
      // Fail-soft: recommendations fall back to top rated / availability.
    }
  }

  List<HomeModel> searchDoctors() {
    final String query = searchController.text.normalizeForSearch();
    final List<HomeModel> all = <HomeModel>[
      ...popularDoctors,
      ...featuredDoctors,
    ];
    if (query.isEmpty) return all;

    final bool wantsSupported = ManagerStrings.searchSupportedKeywords
        .any((String k) => _matchesKeyword(query, k.normalizeForSearch()));
    final bool wantsPaid = ManagerStrings.searchPaidKeywords
        .any((String k) => _matchesKeyword(query, k.normalizeForSearch()));
    final bool wantsGeneral = ManagerStrings.searchGeneralKeywords
        .any((String k) => _matchesKeyword(query, k.normalizeForSearch()));

    final Set<int> seen = <int>{};
    return all.where((HomeModel doctor) {
      if (!seen.add(doctor.id)) return false;

      final String name = (doctor.name ?? '').normalizeForSearch();
      final String specialty =
          (doctor.specialty ?? '').trim().normalizeForSearch();
      final bool hasSpecialty = specialty.isNotEmpty;
      final bool isGeneralSpecialty = ManagerStrings.searchGeneralKeywords
          .any((String k) => specialty == k.normalizeForSearch());

      final bool matchesSpecialtyAlias = ManagerStrings
          .searchSpecialtyAliases.values
          .any((List<String> group) {
        final bool queryInGroup = group
            .any((String k) => _matchesKeyword(query, k.normalizeForSearch()));
        if (!queryInGroup) return false;
        final bool specialtyInGroup = group.any((String k) =>
            specialty == k.normalizeForSearch() ||
            specialty.contains(k.normalizeForSearch()));
        return specialtyInGroup || (!hasSpecialty && wantsGeneral);
      });

      final bool matchesName = name.contains(query);
      final bool matchesSpecialty = hasSpecialty
          ? specialty.contains(query) ||
              (wantsGeneral && isGeneralSpecialty) ||
              matchesSpecialtyAlias
          : wantsGeneral || matchesSpecialtyAlias;
      final bool matchesSupported =
          wantsSupported && doctor.hasSupportedConsultations;
      final bool matchesPaid = wantsPaid && (doctor.coastPerHour ?? 0) > 0;

      return matchesName || matchesSpecialty || matchesSupported || matchesPaid;
    }).toList();
  }

  bool _matchesKeyword(String query, String keyword) {
    if (keyword.isEmpty) return false;
    if (query.contains(keyword)) return true;
    return query.length >= 2 && keyword.startsWith(query);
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

  navigateToProfileInfo() {
    Get.toNamed(Routes.profileRecordsInfo);
  }

  navigateToDoctorDetails(int id) async {
    await disposeDoctorDetails();

    CacheData.setDoctorDetailsId(value: id);
    Get.toNamed(Routes.doctorDetails);
  }

  void testNowReminder() async {
    await NotiService().initNotification();

    DateTime now = DateTime.now();
    DateTime scheduledTime = now.add(Duration(minutes: 1));

    print('≡اـْ Current: $now');
    print('≡ا¤¤ Scheduled for: $scheduledTime');

    await NotiService().notificationsPlugin.zonedSchedule(
          999,
          '≡اْè Reminder',
          'You have an appointment test!',
          tz.TZDateTime.from(scheduledTime, tz.local),
          NotiService().notificationDetails(),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle, // ظ£à
        );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  refreshUserImage() {
    userImage = prefs.getUserImage();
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
    userImage = prefs.getUserImage();
    fetchPatientFullName();
  }
}

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tender/core/storage/local/app_settings_prefs.dart';
import 'package:tender/features/favorites/domain/di/di.dart';
import '../../core/internet_checker/internet_checker.dart';
import '../../core/network/app_api.dart';
import '../../core/network/dio_factory.dart';
import '../../core/notifications/notification_permission.dart';
import '../../core/service/hive_service.dart';
import '../../core/service/notifications_service.dart';
import '../constants/constants.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

final instance = GetIt.instance;
final supabase = Supabase.instance.client;

initModule() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await HiveService.instance.initHive();

  final SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
  // sharedPrefs.clear();



  await Supabase.initialize(
    url: Constants.supaBaseUrl,
    anonKey: Constants.supaAnonKey,
    debug: true,
    authOptions: const FlutterAuthClientOptions(
      authFlowType: AuthFlowType.pkce,
    ),
  );

  if (!GetIt.I.isRegistered<SupabaseClient>()) {
    instance.registerLazySingleton<SupabaseClient>(
      () => Supabase.instance.client,
    );
  }

  if (!GetIt.I.isRegistered<SharedPreferences>()) {
    instance.registerLazySingleton<SharedPreferences>(() => sharedPrefs);
  }

  if (!GetIt.I.isRegistered<AppSettingsPrefs>()) {
    instance.registerLazySingleton<AppSettingsPrefs>(
        () => AppSettingsPrefs(instance()));
  }
  if (!GetIt.I.isRegistered<NetworkInfo>()) {
    GetIt.I.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(
        InternetConnection.createInstance(
          customCheckOptions: [
            InternetCheckOption(
              uri: Uri.parse(
                Constants.checkConnectionEndpoint,
              ),
              timeout: const Duration(
                seconds: Constants.connectionTimeOut,
              ),
            )
          ],
        ),
      ),
    );
  }

  if (!GetIt.I.isRegistered<DioFactory>()) {
    instance.registerLazySingleton<DioFactory>(() => DioFactory());
  }
  Dio dio = await instance<DioFactory>().getDio();
  if (!GetIt.I.isRegistered<AppService>()) {
    instance.registerLazySingleton<AppService>(() => AppService(dio));
  }

  NotiService().initNotification();

  if (supabase.auth.currentUser != null) {
    initFavorites();
  }
}

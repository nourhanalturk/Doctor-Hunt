
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:tender/config/constants/hive_constants.dart';
import 'package:tender/core/storage/local/hive_registrar.g.dart';

class HiveService {
  static final HiveService _instance = HiveService._internal();

  HiveService._internal();

  static HiveService get instance => _instance;

  Future<void> initHive() async {
    await Hive.initFlutter();
    Hive.registerAdapters();
    await Hive.openBox(HiveConstants.homeBox);
  }
}

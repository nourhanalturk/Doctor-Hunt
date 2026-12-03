import 'package:hive_ce/hive.dart';

import 'package:tender/core/enums/section_enum.dart';
import 'package:tender/features/home/domain/model/home_data_model.dart';
part 'hive_adapter.g.dart';

@GenerateAdapters([
  AdapterSpec<HomeModel>(),
  AdapterSpec<SectionType>(),
])
class HiveAdapters {}
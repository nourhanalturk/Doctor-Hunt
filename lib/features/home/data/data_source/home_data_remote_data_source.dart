import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tender/config/constants/supabase_fields_constants.dart';
import 'package:tender/config/constants/supabase_tables_constants.dart';

import '../response/home_data_response.dart';

abstract class HomeRemoteDataSource {
  Future<List<HomeResponse>> getHomeSections();

  Future<String?> getPatientFullName();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final SupabaseClient client;

  HomeRemoteDataSourceImpl(this.client);

  @override
  Future<List<HomeResponse>> getHomeSections() async {
    final response = await client
        .from(SupabaseTableConstants.homeData)
        .select()
        .order(SupabaseFieldsConstants.createdAt, ascending: false);

    final supportedDoctorIds = await _getSupportedDoctorIds();

    return response.map((json) {
      final map = Map<String, dynamic>.from(json as Map);
      final id = map[SupabaseFieldsConstants.id];
      final doctorId = id is num ? id.toInt() : int.tryParse('$id');
      final hasSupportedFromData =
          map[SupabaseFieldsConstants.hasSupportedConsultations] == true;
      final hasSupportedAutomatically =
          doctorId != null && supportedDoctorIds.contains(doctorId);
      map[SupabaseFieldsConstants.hasSupportedConsultations] =
          hasSupportedFromData || hasSupportedAutomatically;
      return HomeResponse.fromJson(map);
    }).toList();
  }

  Future<Set<int>> _getSupportedDoctorIds() async {
    final Set<int> ids = <int>{};

    try {
      final allocations = await client
          .from(SupabaseTableConstants.doctorSupportAllocations)
          .select(
            '${SupabaseFieldsConstants.doctorId}, allocated_hours, used_hours, allocated_amount, used_amount',
          )
          .eq(SupabaseFieldsConstants.status, 'active');

      for (final row in allocations) {
        final map = row as Map;
        final value = map[SupabaseFieldsConstants.doctorId];
        final doctorId = value is num ? value.toInt() : int.tryParse('$value');
        if (doctorId == null) continue;

        final allocatedHours = (map['allocated_hours'] as num?)?.toInt() ?? 0;
        final usedHours = (map['used_hours'] as num?)?.toInt() ?? 0;
        final allocatedAmount = (map['allocated_amount'] as num?)?.toDouble() ?? 0;
        final usedAmount = (map['used_amount'] as num?)?.toDouble() ?? 0;
        final hasRemainingCapacity =
            allocatedHours > usedHours || allocatedAmount > usedAmount;

        if (hasRemainingCapacity) {
          ids.add(doctorId);
        }
      }
    } catch (_) {
      // Fail-soft: support allocations are an enhancement; home should still load.
    }

    try {
      final today = DateTime.now().toIso8601String().split('T').first;
      final times = await client
          .from(SupabaseTableConstants.availableTimes)
          .select(
            '${SupabaseFieldsConstants.doctorId}, '
            '${SupabaseFieldsConstants.supportedAvailableTime}',
          )
          .gte(SupabaseFieldsConstants.availableDate, today);

      for (final row in times) {
        final map = row as Map;
        final supported = map[SupabaseFieldsConstants.supportedAvailableTime];
        final hasSupportedTimes = supported is List && supported.isNotEmpty;
        if (!hasSupportedTimes) continue;
        final value = map[SupabaseFieldsConstants.doctorId];
        final doctorId = value is num ? value.toInt() : int.tryParse('$value');
        if (doctorId != null) ids.add(doctorId);
      }
    } catch (_) {
      // Fail-soft: if supported slots cannot be read, keep existing home behavior.
    }

    return ids;
  }

  @override
  Future<String?> getPatientFullName() async {
    final patientId = client.auth.currentUser?.id;
    if (patientId == null) {
      return null;
    }

    final response = await client
        .from(SupabaseTableConstants.patients)
        .select(SupabaseFieldsConstants.fullName)
        .eq(SupabaseFieldsConstants.patientId, patientId)
        .maybeSingle();

    return response?[SupabaseFieldsConstants.fullName] as String?;
  }
}

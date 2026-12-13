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

    final availability = await _getDoctorAvailabilitySignals();

    return response.map((json) {
      final map = Map<String, dynamic>.from(json as Map);
      final id = map[SupabaseFieldsConstants.id];
      final doctorId = id is num ? id.toInt() : int.tryParse('$id');
      final hasSupportedFromData =
          map[SupabaseFieldsConstants.hasSupportedConsultations] == true;
      final signals = doctorId == null ? null : availability[doctorId];
      final hasSupportedAutomatically = signals?.hasSupported ?? false;
      final hasUpcomingAvailability = signals?.hasUpcoming ?? false;
      map[SupabaseFieldsConstants.hasSupportedConsultations] =
          hasSupportedFromData || hasSupportedAutomatically;
      map['has_upcoming_availability'] = hasUpcomingAvailability;
      return HomeResponse.fromJson(map);
    }).toList();
  }

  Future<Map<int, _DoctorAvailabilitySignals>>
      _getDoctorAvailabilitySignals() async {
    final Map<int, _DoctorAvailabilitySignals> result =
        <int, _DoctorAvailabilitySignals>{};

    void mark(int doctorId, {bool supported = false, bool upcoming = false}) {
      final current = result[doctorId] ?? const _DoctorAvailabilitySignals();
      result[doctorId] =
          current.merge(supported: supported, upcoming: upcoming);
    }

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
        final allocatedAmount =
            (map['allocated_amount'] as num?)?.toDouble() ?? 0;
        final usedAmount = (map['used_amount'] as num?)?.toDouble() ?? 0;
        final hasRemainingCapacity =
            allocatedHours > usedHours || allocatedAmount > usedAmount;

        if (hasRemainingCapacity) {
          mark(doctorId, supported: true);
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
            '${SupabaseFieldsConstants.availableTime}, '
            '${SupabaseFieldsConstants.supportedAvailableTime}',
          )
          .gte(SupabaseFieldsConstants.availableDate, today);

      for (final row in times) {
        final map = row as Map;
        final value = map[SupabaseFieldsConstants.doctorId];
        final doctorId = value is num ? value.toInt() : int.tryParse('$value');
        if (doctorId == null) continue;

        final supported = map[SupabaseFieldsConstants.supportedAvailableTime];
        final normal = map[SupabaseFieldsConstants.availableTime];
        final hasSupportedTimes = supported is List && supported.isNotEmpty;
        final hasNormalTimes = normal is List && normal.isNotEmpty;
        if (hasSupportedTimes) mark(doctorId, supported: true, upcoming: true);
        if (hasNormalTimes) mark(doctorId, upcoming: true);
      }
    } catch (_) {
      // Fail-soft: if supported slots cannot be read, keep existing home behavior.
    }

    return result;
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

class _DoctorAvailabilitySignals {
  const _DoctorAvailabilitySignals({
    this.hasSupported = false,
    this.hasUpcoming = false,
  });

  final bool hasSupported;
  final bool hasUpcoming;

  _DoctorAvailabilitySignals merge({
    bool supported = false,
    bool upcoming = false,
  }) {
    return _DoctorAvailabilitySignals(
      hasSupported: hasSupported || supported,
      hasUpcoming: hasUpcoming || upcoming,
    );
  }
}

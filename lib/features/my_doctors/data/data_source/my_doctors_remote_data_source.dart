import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../config/constants/supabase_fields_constants.dart';
import '../../../../config/constants/supabase_tables_constants.dart';
import '../response/doctor_ids_response.dart';
import '../response/my_doctors_response.dart';

abstract class MyDoctorsRemoteDataSource {
  Future<List<DoctorIdsResponse>> getDoctorIds();

  Future<List<MyDoctorsResponse>> getDoctorDetails(List<int> doctorIds);
}

class MyDoctorsRemoteDataSourceImpl implements MyDoctorsRemoteDataSource {
  final SupabaseClient client;

  MyDoctorsRemoteDataSourceImpl(this.client);

  @override
  Future<List<DoctorIdsResponse>> getDoctorIds() async {
    final String? patientId = client.auth.currentUser?.id;
    if (patientId == null || patientId.isEmpty) return const [];

    final response = await client
        .from(SupabaseTableConstants.appointments)
        .select(SupabaseFieldsConstants.doctorId)
        .eq(SupabaseFieldsConstants.patientId, patientId);

    return response
        .map((e) => DoctorIdsResponse.fromJson(e))
        .where((e) => e.doctorId != null)
        .toList();
  }

  @override
  Future<List<MyDoctorsResponse>> getDoctorDetails(List<int> doctorIds) async {
    if (doctorIds.isEmpty) return const [];

    final response = await client
        .from(SupabaseTableConstants.homeData)
        .select(
          '${SupabaseFieldsConstants.id}, '
          '${SupabaseFieldsConstants.name}, '
          '${SupabaseFieldsConstants.image}',
        )
        .inFilter(SupabaseFieldsConstants.id, doctorIds);

    return response.map((e) => MyDoctorsResponse.fromJson(e)).toList();
  }
}

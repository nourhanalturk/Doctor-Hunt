import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tender/config/constants/supabase_fields_constants.dart';
import 'package:tender/config/constants/supabase_tables_constants.dart';

import '../request/submit_review_request.dart';

abstract class ReviewsRemoteDataSource {
  Future<void> submitReview(SubmitReviewRequest request);

  Future<Set<String>> getReviewedAppointmentIds();
}

class ReviewsRemoteDataSourceImpl implements ReviewsRemoteDataSource {
  final SupabaseClient client;

  ReviewsRemoteDataSourceImpl(this.client);

  @override
  Future<void> submitReview(SubmitReviewRequest request) async {
    await client
        .from(SupabaseTableConstants.doctorReviews)
        .insert(request.toJson());
  }

  @override
  Future<Set<String>> getReviewedAppointmentIds() async {
    final String? patientId = client.auth.currentUser?.id;
    if (patientId == null || patientId.isEmpty) {
      return <String>{};
    }

    final response = await client
        .from(SupabaseTableConstants.doctorReviews)
        .select(SupabaseFieldsConstants.appointmentId)
        .eq(SupabaseFieldsConstants.patientId, patientId);

    return response
        .map(
          (row) =>
              (row[SupabaseFieldsConstants.appointmentId] ?? '').toString(),
        )
        .where((appointmentId) => appointmentId.isNotEmpty)
        .toSet();
  }
}

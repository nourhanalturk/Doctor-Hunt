import '../../../../config/constants/supabase_fields_constants.dart';

class SubmitReviewRequest {
  final String appointmentId;
  final int doctorId;
  final String patientId;
  final int rating;
  final String? comment;

  SubmitReviewRequest({
    required this.appointmentId,
    required this.doctorId,
    required this.patientId,
    required this.rating,
    this.comment,
  });

  Map<String, dynamic> toJson() {
    final String trimmedComment = (comment ?? '').trim();

    return {
      SupabaseFieldsConstants.appointmentId: appointmentId,
      SupabaseFieldsConstants.doctorId: doctorId,
      SupabaseFieldsConstants.patientId: patientId,
      SupabaseFieldsConstants.rating: rating,
      SupabaseFieldsConstants.comment:
          trimmedComment.isEmpty ? null : trimmedComment,
    };
  }
}

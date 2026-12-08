import '../../../../config/constants/supabase_fields_constants.dart';

class AddAppointmentRequest {
  final int doctorId;
  final String patientId;
  final DateTime appointmentTime;
  final String status;
  final String? dependentName;
  final String? contactNumber;
  final String? dependentImageUrl;
  final String consultationType;
  final String supportStatus;
  final String? supportDocumentPath;
  final DateTime? supportRequestedAt;
  final String? supportFundId;
  final double coveredAmount;

  AddAppointmentRequest({
    required this.doctorId,
    required this.patientId,
    required this.appointmentTime,
    this.status = 'pending',
    this.dependentName,
    this.contactNumber,
    this.dependentImageUrl,
    this.consultationType = 'paid',
    this.supportStatus = 'not_required',
    this.supportDocumentPath,
    this.supportRequestedAt,
    this.supportFundId,
    this.coveredAmount = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      SupabaseFieldsConstants.doctorId: doctorId,
      SupabaseFieldsConstants.patientId: patientId,
      SupabaseFieldsConstants.appointmentTime:
          appointmentTime.toIso8601String(),
      SupabaseFieldsConstants.status: status,
      SupabaseFieldsConstants.dependentName: dependentName,
      SupabaseFieldsConstants.contactNumber: contactNumber,
      SupabaseFieldsConstants.dependentImageUrl: dependentImageUrl,
      SupabaseFieldsConstants.consultationType: consultationType,
      SupabaseFieldsConstants.supportStatus: supportStatus,
      SupabaseFieldsConstants.supportDocumentPath: supportDocumentPath,
      SupabaseFieldsConstants.supportRequestedAt:
          supportRequestedAt?.toIso8601String(),
      SupabaseFieldsConstants.supportFundId: supportFundId,
      SupabaseFieldsConstants.coveredAmount: coveredAmount,
    };
  }
}
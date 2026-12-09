import 'package:tender/core/extensions/extensions.dart';
import '../../domain/model/appointment_model.dart';
import '../response/appointment_response.dart';

extension AppointmentMapper on AddAppointmentResponse {
  AppointmentModel toDomain() => AppointmentModel(
    appointmentId: appointmentId.onNull(),
    doctorId: doctorId.onNull(),
    patientId: patientId.onNull(),
    appointmentTime: appointmentTime ?? DateTime.now(),
    status: status.onNull(),
    dependentName: dependentName.onNull(),
    contactNumber: contactNumber.onNull(),
    dependentImageUrl: dependentImageUrl.onNull(),
    createdAt: createdAt ?? DateTime.now(),
    consultationType: consultationType.onNull().isEmpty
        ? 'paid'
        : consultationType.onNull(),
    supportStatus:
        supportStatus.onNull().isEmpty ? 'not_required' : supportStatus.onNull(),
  );
}
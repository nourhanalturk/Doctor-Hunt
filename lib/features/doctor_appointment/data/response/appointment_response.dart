import 'package:json_annotation/json_annotation.dart';
import '../../../../config/constants/response_constants.dart';

part 'appointment_response.g.dart';

@JsonSerializable()
class AddAppointmentResponse {
  @JsonKey(name: ResponseConstants.appointmentId)
  String? appointmentId;

  @JsonKey(name: ResponseConstants.doctorId)
  int? doctorId;

  @JsonKey(name: ResponseConstants.patientId)
  String? patientId;

  @JsonKey(name: ResponseConstants.appointmentTime, fromJson: _fromJson, toJson: _toJson)
  DateTime? appointmentTime;

  @JsonKey(name: ResponseConstants.status)
  String? status;

  @JsonKey(name: ResponseConstants.dependentName)
  String? dependentName;

  @JsonKey(name: ResponseConstants.contactNumber)
  String? contactNumber;

  @JsonKey(name: ResponseConstants.dependentImageUrl)
  String? dependentImageUrl;

  @JsonKey(name: ResponseConstants.createdAt, fromJson: _fromJson, toJson: _toJson)
  DateTime? createdAt;

  @JsonKey(name: ResponseConstants.consultationType)
  String? consultationType;

  @JsonKey(name: ResponseConstants.supportStatus)
  String? supportStatus;

  AddAppointmentResponse({
    this.appointmentId,
    this.doctorId,
    this.patientId,
    this.appointmentTime,
    this.status,
    this.dependentName,
    this.contactNumber,
    this.dependentImageUrl,
    this.createdAt,
    this.consultationType,
    this.supportStatus,
  });

  factory AddAppointmentResponse.fromJson(Map<String, dynamic> json) =>
      _$AddAppointmentResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AddAppointmentResponseToJson(this);

  static DateTime _fromJson(String timestamp) => DateTime.parse(timestamp);
  static String _toJson(DateTime? time) => time?.toIso8601String() ?? '';
}

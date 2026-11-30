import 'package:tender/config/constants/supabase_fields_constants.dart';

class MyDoctorsModel {
  final int doctorId;
  final String doctorName;
  final String image;

  MyDoctorsModel({
    required this.doctorId,
    required this.doctorName,
    required this.image,
  });

  factory MyDoctorsModel.fromJson(Map<String, dynamic> json) {
    return MyDoctorsModel(
      doctorId: _parseId(json[SupabaseFieldsConstants.id]),
      doctorName: json[SupabaseFieldsConstants.name] as String? ?? '',
      image: json[SupabaseFieldsConstants.image] as String? ?? '',
    );
  }
}

int _parseId(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? 0;
}

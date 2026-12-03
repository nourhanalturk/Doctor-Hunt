import '../../../../config/constants/supabase_fields_constants.dart';

class MyDoctorsResponse {
  final int doctorId;
  final String name;
  final String image;

  MyDoctorsResponse({
    required this.doctorId,
    required this.name,
    required this.image,
  });

  factory MyDoctorsResponse.fromJson(Map<String, dynamic> json) {
    return MyDoctorsResponse(
      doctorId: _parseId(json[SupabaseFieldsConstants.id]),
      name: json[SupabaseFieldsConstants.name] as String? ?? '',
      image: json[SupabaseFieldsConstants.image] as String? ?? '',
    );
  }
}

int _parseId(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? 0;
}

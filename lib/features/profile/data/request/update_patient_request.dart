import 'package:tender/config/constants/supabase_fields_constants.dart';

class UpdatePatientRequest {
  final String patientId;
  final String name;
  final String contactNumber;
  final String imageUrl;

  UpdatePatientRequest({
    required this.patientId,
    required this.name,
    required this.contactNumber,
    required this.imageUrl,
  });

  /// Only include fields that actually have a value. Sending an empty string
  /// would overwrite the existing patient data when the user changes just the
  /// profile photo.
  Map<String, dynamic> toJson() => {
        if (name.trim().isNotEmpty) SupabaseFieldsConstants.fullName: name.trim(),
        if (contactNumber.trim().isNotEmpty)
          SupabaseFieldsConstants.contactNumber: contactNumber.trim(),
        if (imageUrl.trim().isNotEmpty)
          SupabaseFieldsConstants.profileImageUrl: imageUrl.trim(),
      };
}

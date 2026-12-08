import '../../../../config/constants/supabase_fields_constants.dart';

class AvailableTimesResponse {
  final List<dynamic> availableTimes;
  final List<dynamic> supportedAvailableTimes;

  AvailableTimesResponse({
    required this.availableTimes,
    this.supportedAvailableTimes = const <dynamic>[],
  });

  factory AvailableTimesResponse.fromJson(Map<String, dynamic> json) {
    return AvailableTimesResponse(
      availableTimes:
          (json[SupabaseFieldsConstants.availableTime] as List?) ??
              const <dynamic>[],
      supportedAvailableTimes:
          (json[SupabaseFieldsConstants.supportedAvailableTime] as List?) ??
              const <dynamic>[],
    );
  }
}

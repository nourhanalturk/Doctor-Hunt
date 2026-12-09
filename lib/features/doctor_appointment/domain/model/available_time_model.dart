class AvailableTimeModel {
  final DateTime dateTime;
  final bool isSupported;

  const AvailableTimeModel({
    required this.dateTime,
    this.isSupported = false,
  });
}

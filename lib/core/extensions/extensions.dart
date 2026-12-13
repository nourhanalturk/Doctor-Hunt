import '../../config/constants/constants.dart';

/// Non Null String to handle the null safety for string
extension NonNullString on String? {
  String onNull() {
    if (this == null) {
      return '';
    } else {
      return this!;
    }
  }
}

/// Non Null Locale to handle the null safety for local(string)
extension NonNullLocale on String? {
  /// Normalizes any stored value (including old translated labels such as
  /// "Arabic"/"العربية") to a real locale code used by the asset files.
  String pareWithDefaultLocale() {
    final String value = (this ?? '').trim().toLowerCase();
    if (value == Constants.arabic ||
        value == 'arabic' ||
        value == 'العربية' ||
        value.startsWith('ar')) {
      return Constants.arabic;
    }
    if (value == Constants.english ||
        value == 'english' ||
        value == 'الإنجليزية' ||
        value.startsWith('en')) {
      return Constants.english;
    }
    return Constants.english;
  }
}

extension NonNullBool on bool? {
  bool onNull() {
    if (this == null) {
      return false;
    } else {
      return this!;
    }
  }
}

/// Non Null Bool to handle the null safety for bool
extension NonNullBoolNotification on bool? {
  bool onNotify() {
    if (this == null) {
      return true;
    } else {
      return this!;
    }
  }
}

/// Non Null Double to handle the null safety for double
extension NonNullDouble on double? {
  double onNull() {
    if (this == null) {
      return 0;
    } else {
      return this!;
    }
  }
}

/// Non Null Int to handle the null safety for integers
extension NonNullInt on int? {
  int onNull() {
    if (this == null) {
      return 0;
    } else {
      return this!;
    }
  }
}

/// Non Null list to handle the null safety for lists
extension NonNullList<T> on List<T>? {
  List<T> onNull() {
    if (this == null) {
      return [];
    } else {
      return this!;
    }
  }
}

/// Non Null Function to handle the null safety for functions
extension NonNullFunction on Function()? {
  Function() onNull() {
    if (this == null) {
      return () {};
    } else {
      return this!;
    }
  }
}

/// Non Null DateTime to handle the null safety for dates,times
extension NonNullDateTime on DateTime? {
  DateTime onNull() {
    if (this == null) {
      return DateTime.now();
    } else {
      return this!;
    }
  }
}

/// Extension to capitalize the first letter for string
extension StringExtension on String {
  String capitalize() {
    if (isEmpty) {
      return this;
    }
    return this[0].toUpperCase() + substring(1);
  }

  /// Normalizes Arabic/Latin text for tolerant search matching.
  String normalizeForSearch() {
    return toLowerCase()
        .trim()
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .replaceAll('ؤ', 'و')
        .replaceAll('ئ', 'ي');
  }
}

/// On Null Bool to handle the null safety for bool from env(UnKnownType)
extension OnNullBool on String? {
  bool onNullBool() {
    if (this == null) {
      return false;
    } else {
      return bool.parse(this!);
    }
  }
}

extension OnNullImage on String? {
  String onNullImage() {
    if (this == null || this!.isEmpty || !this!.startsWith('http')) {
      return Constants.defaultImageUrl;
    }
    return this!;
  }
}

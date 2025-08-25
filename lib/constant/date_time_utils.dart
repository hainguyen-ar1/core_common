import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime? {
  bool get isPastDate {
    return this != null && this!.isBefore(DateTime.now());
  }

  int get age {
    if (this == null) {
      return 0;
    }
    DateTime currentDate = DateTime.now();
    int age = currentDate.year - this!.year;
    int month1 = currentDate.month;
    int month2 = this!.month;
    if (month2 > month1) {
      age--;
    } else if (month1 == month2) {
      int day1 = currentDate.day;
      int day2 = this!.day;
      if (day2 > day1) {
        age--;
      }
    }
    return age;
  }

  bool get isNoExpiredDate {
    if (this == null) {
      return true;
    }
    if (this!.day == 31 && this!.month == 12 && this!.year == 9999) {
      return true;
    }
    return false;
  }

  DateTime? get toExpiredDate {
    if (isNoExpiredDate) {
      return expiredDate;
    }
    return this;
  }

  DateTime get expiredDate {
    return DateTime(9999, 12, 31);
  }

  bool get isToday {
    if (this == null) return false;
    final now = DateTime.now();
    return DateTime(this!.year, this!.month, this!.day)
            .difference(DateTime(now.year, now.month, now.day))
            .inDays ==
        0;
  }

  bool get isTheDayAfter {
    if (this == null) return false;
    return this!.difference(DateTime.now()).inDays > 0;
  }

  String toHHmmString({String format = 'HH:mm', String locale = 'vi'}) {
    if (this != null) {
      return DateFormat(format, locale).format(this!);
    }
    return '';
  }

  String toDefaultString(
      {String format = 'HH:mm, dd/MM/yyyy', String locale = 'vi'}) {
    if (this == null) {
      return '';
    }
    return DateFormat(format, locale).format(this!);
  }

  String toCommonString({
    String format = 'dd/MM/yyyy',
    String locale = 'vi',
  }) {
    if (this == null) {
      return '';
    }
    return DateFormat(format, locale).format(this!);
  }

  String toSimpleString({String? format, String locale = 'vi'}) {
    if (this != null) {
      String dateFormat = format ?? 'dd/MM/yyyy';
      if (isToday) {
        dateFormat = 'HH:mm';
      }
      return DateFormat(dateFormat, locale).format(this!);
    }
    return '';
  }

  String toNotifyString({String? format, String locale = 'vi'}) {
    if (this != null) {
      String dateFormat = format ?? 'dd/MM/yyyy';
      if (isToday) {
        dateFormat = 'HH:mm';
      }
      return DateFormat(dateFormat, locale).format(this!);
    }
    return '';
  }
}

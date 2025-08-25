extension RemainingTime on int {
  String toRemainingTime() {
    final int day = this ~/ (60 * 60 * 24);
    final int hour = this ~/ (60 * 60) % 24;
    // final int min = (this) ~/ 60 % 60;
    // final int second = ((this) % 60).toInt();
    var result = '';

    if (day > 0) result += '$day ngày ';
    if (hour > 0) result += '$hour giờ ';
    // if (min > 0) result += '$min phút ';
    // if (second > 0) result += '$second giây ';
    return result;
  }
}

extension StringCapialize on String {
  String toCapitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }

  String toJson() => this;
}

extension EmailValidation on String {
  bool get isValidEmail {
    if (isNotEmpty) {
      String pattern =
          r'^(([^<>()[\]\\.\-_,;:\s@\"]+([\.\_\-][^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
      RegExp regex = RegExp(pattern);
      if (!regex.hasMatch(this)) {
        return false;
      } else {
        return true;
      }
    }
    return true;
  }
}

extension BarCodeValidation on String {
  bool get isValidBarcode {
    final RegExp regExp = RegExp('([0-9]{12})');
    return regExp.hasMatch(this);
  }
}

extension StrongPasswordValidation on String {
  bool get isValidStrongPassword {
    final RegExp regExp = RegExp(
        "((?=.*\\d)(?=.*[a-z])(?=.*[A-Z])(?=.*[@#\$%!*^&,.`';:?/()\\[\\]><|{}=+_\\-~\\\\]).{8,15})");
    return regExp.hasMatch(this);
  }

  bool get isValidMinimumCharacter {
    return length >= 6;
  }
}

extension VietnamePhoneNumberValidation on String {
  bool get isValidPhoneNumber {
    const mobilePhoneNumberPattern =
        '(\\+84)+(3[23456789]|5[25689]|7[06789]|8[123456789]|9[012346789])+([0-9]{7})\\b';
    final RegExp regExp = RegExp(mobilePhoneNumberPattern);
    return regExp.hasMatch(normalizePhoneNumber);
  }

  String get normalizePhoneNumber {
    return replaceAll(' ', '')
        .replaceAll('-', '')
        .replaceAll(RegExp(r'[\\(,\\)]'), '');
  }

  String get normalizeVietnamePhoneNumber {
    final normalized = normalizePhoneNumber;
    String value = '';

    if (normalized.startsWith('+84')) {
      value = '0${normalized.substring(3)}';
    } else if (normalized.startsWith('(+84)')) {
      value = '0${normalized.substring(5)}';
    }
    return value;
  }

  String get formatSurfixPhoneNumber {
    final normalized = normalizePhoneNumber;
    String value = '';

    if (normalized.startsWith('0')) {
      value = '+84${normalized.substring(1)}';
    } else if (normalized.startsWith('+840')) {
      value = '+84${normalized.substring(4)}';
    } else if (normalized.startsWith(RegExp(r'[1-9]'))) {
      value = '+84$normalized';
    } else {
      value = normalized;
    }
    return value;
  }

  String get formatPhoneNumber {
    RegExp formatRegex = RegExp(r'(\+84)(\d{2})(\d{3})(\d+)');
    if (formatRegex.hasMatch(this)) {
      return replaceFirstMapped(
          formatRegex, (m) => '(${m[1]}) ${m[2]} ${m[3]} ${m[4]}');
    }

    formatRegex = RegExp(r'(\+84)(\d{2})(\d+)');
    if (formatRegex.hasMatch(this)) {
      return replaceFirstMapped(
          formatRegex, (m) => '(${m[1]}) ${m[2]} ${m[3]}');
    }

    formatRegex = RegExp(r'(\+84)(\d+)');
    if (formatRegex.hasMatch(this)) {
      return replaceFirstMapped(formatRegex, (m) => '(${m[1]}) ${m[2]}');
    }

    formatRegex = RegExp(r'(\+84)(\d+)');
    if (formatRegex.hasMatch(this)) {
      return replaceFirstMapped(formatRegex, (m) => '(${m[1]}) ${m[2]}');
    }

    formatRegex = RegExp(r'(\+84)');
    if (formatRegex.hasMatch(this)) {
      return replaceFirstMapped(formatRegex, (m) => '(${m[1]})');
    }

    return this;
  }

  String get formatSimplePhoneNumber {
    RegExp formatRegex = RegExp(r'(\d{3})(\d{3})(\d+)');
    if (formatRegex.hasMatch(this)) {
      return replaceFirstMapped(formatRegex, (m) => '${m[1]}-${m[2]}-${m[3]}');
    }

    formatRegex = RegExp(r'(\d{3})(\d+)');
    if (formatRegex.hasMatch(this)) {
      return replaceFirstMapped(formatRegex, (m) => '${m[1]}-${m[2]}');
    }

    formatRegex = RegExp(r'(\d+)');
    if (formatRegex.hasMatch(this)) {
      return replaceFirstMapped(formatRegex, (m) => '${m[1]}');
    }

    return this;
  }
}

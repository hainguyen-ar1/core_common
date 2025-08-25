import 'package:flutter/services.dart';
import 'package:com_common/extension/string_extension.dart';

class SimplePhoneNumberTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    if (oldValue.text == newValue.text) {
      return newValue;
    }

    final normalized = newValue.text.normalizePhoneNumber;
    // String value = '';

    // if (normalized.startsWith('0')) {
    //   value = normalized.substring(1);
    // } else {
    //   value = normalized;
    // }

    final formatted = normalized.formatSimplePhoneNumber;
    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

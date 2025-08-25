import 'package:flutter/services.dart';
import 'package:com_common/extension/string_extension.dart';

class PhoneNumberTextFormatter extends TextInputFormatter {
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
    String value = '';

    if (normalized.startsWith('0')) {
      value = '+84${normalized.substring(1)}';
    } else if (normalized.startsWith('+840')) {
      value = '+84${normalized.substring(4)}';
    } else if (newValue.text.startsWith('+840')) {
      value = '+84${newValue.text.substring(4)}';
    } else if (newValue.text.startsWith(RegExp(r'[1-9]'))) {
      value = '+84${newValue.text}';
    } else {
      value = normalized;
    }

    final formatted = value.formatPhoneNumber;
    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

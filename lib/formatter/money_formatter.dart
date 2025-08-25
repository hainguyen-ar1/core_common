import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class CurrencyUtil extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    const currencySymbol = 'VND';
    if (newValue.text.isEmpty || newValue.text.trim() == currencySymbol) {
      return newValue.copyWith(text: '');
    } else if (newValue.text.compareTo(oldValue.text) != 0) {
      final f =
          NumberFormat("#,###");
      var num = int.parse(newValue.text.replaceAll(RegExp('[^0-9]'), ''));
      final newString = '${f.format(num).trim()} $currencySymbol';
      return TextEditingValue(
        text: newString,
        selection: TextSelection.collapsed(
            offset: (newString.length - 1) - currencySymbol.length),
      );
    } else {
      return newValue;
    }
  }
}
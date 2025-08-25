import 'package:com_common/common.dart';

String formatCurrency(dynamic money, [String? separator = "."]) {
  if (money != null) {
    final formatStyle = NumberFormat('#,###');
    return separator == null
        ? formatStyle.format(money)
        : formatStyle.format(money).replaceAll(',', separator);
  } else {
    return '0';
  }
}

String parseStringToCurrency(String stringCurrency, String currencySymbol) {
  final f = NumberFormat('#,###');
  var num = int.parse(stringCurrency.replaceAll(RegExp('[^0-9]'), ''));
  return '${f.format(num).trim()} $currencySymbol';
}

String parsePrefixStringToCurrency(
    String stringCurrency, String currencySymbol) {
  final f = NumberFormat('#,###');
  try {
    var num = int.parse(stringCurrency.replaceAll(RegExp('[^0-9]'), ''));
    return '$currencySymbol${f.format(num).trim()}';
  } catch (e) {
    return '';
  }
}

double covertStringToDouble(String text) {
  var withoutEquals = text.replaceAll(',', '');
  var resultString = withoutEquals.replaceAll('VND', '');
  double resultDouble = double.parse(resultString);
  return resultDouble;
}

String convertCurrencyToString(String text) {
  var withoutEquals = text.replaceAll(',', '');
  var resultString = withoutEquals.replaceAll('VND', '');
  return resultString.trim();
}

String parseDateTimeToString(dynamic dataConvert,
    {String fromFormat = 'dd/MM/yyyy', String toFormat = 'dd/MM/yyyy'}) {
  if (dataConvert is DateTime) {
    return DateFormat(toFormat).format(dataConvert);
  }
  if (dataConvert is String) {
    final parseDate = parseStringToDateTime(dataConvert, fromFormat);
    return parseDateTimeToString(parseDate,
        fromFormat: fromFormat, toFormat: toFormat);
  }
  return '';
}

DateTime parseStringToDateTime(String dateString, String format) {
  return DateFormat(format).parse(dateString);
}

extension StringExtension on String? {
  String get orEmpty {
    return this ?? '';
  }

  bool get isDisplayField {
    return this != null && this == 'DISPLAYING';
  }
}

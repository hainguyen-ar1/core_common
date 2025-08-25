extension DoubleExtension on double {
  String toVnd() {
    return '${toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},') ?? '0'} đ';
  }
}

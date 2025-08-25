extension RemainingTime on int {
  String toRemainingTime() {
    final int hour = this ~/ 3600;
    final int min = (this % 3600) ~/ 60;
    final int second = (this % 60).toInt();
    var result = '';

    if (hour > 0) result += '$hour giờ ';
    if (min > 0) result += '$min phút ';
    if (second > 0) result += '$second giây ';
    return result;
  }
}

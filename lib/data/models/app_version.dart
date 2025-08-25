import 'package:equatable/equatable.dart';

class AppVersion extends Equatable {
  final int major;
  final int minor;
  final int patch;

  const AppVersion(
      {required this.major, required this.minor, required this.patch});

  static AppVersion fromString(String version) {
    final splited = version.split('.');
    int m = 0;
    int n = 0;
    int p = 0;
    if (splited.isNotEmpty) {
      m = int.parse(splited[0]);
    }

    if (splited.length > 1) {
      n = int.tryParse(splited[1]) ?? 1;
    }

    if (splited.length > 2) {
      p = int.parse(splited[2]);
    }
    return AppVersion(major: m, minor: n, patch: p);
  }

  bool isAbove(AppVersion appVersion) {
    if (major != appVersion.major) {
      return major > appVersion.major;
    } else if (minor != appVersion.minor) {
      return minor > appVersion.minor;
    } else if (patch != appVersion.patch) {
      return patch > appVersion.patch;
    } else {
      return false;
    }
  }

  @override
  List<Object?> get props => [major, minor, patch];
}

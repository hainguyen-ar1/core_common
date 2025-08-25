import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:com_common/core/store/shared_preferences.dart';

class CommonSecureStoreImpl
    extends CommonSharedPreferences<FlutterSecureStorage> {
  IOSOptions _getIosStorageOption() {
    return const IOSOptions(accessibility: KeychainAccessibility.first_unlock);
  }

  AndroidOptions _getAndroidStorageOption() {
    return const AndroidOptions(encryptedSharedPreferences: true);
  }

  FlutterSecureStorage getSecureStorage() => FlutterSecureStorage(
      iOptions: _getIosStorageOption(), aOptions: _getAndroidStorageOption());

  @override
  Future<bool> setString(String key, String value) async {
    await getSecureStorage().write(key: key, value: value);
    return Future.value(true);
  }

  @override
  Future<String?> getString(String key) {
    return getSecureStorage().read(
      key: key,
    );
  }

  @override
  Future<bool> setDouble(String key, double value) {
    return setString(key, value.toString());
  }

  @override
  Future<double?> getDouble(String key) async {
    try {
      final value = await getString(key);
      if (value != null) {
        return Future.value(double.tryParse(value));
      }
    } catch (_) {}
    return Future.value(null);
  }

  @override
  Future<bool> setBool(String key, bool value) {
    return setString(key, value.toString());
  }

  @override
  Future<bool?> getBool(String key) async {
    final value = await getString(key);
    return Future.value(value == 'true');
  }

  @override
  Future<bool> setInt(String key, int value) {
    return setString(key, value.toString());
  }

  @override
  Future<int?> getInt(String key) async {
    try {
      final value = await getString(key);
      if (value != null) {
        return Future.value(int.tryParse(value));
      }
    } catch (_) {}
    return Future.value(null);
  }

  @override
  Future<bool> remove(String key) async {
    await getSecureStorage().delete(
      key: key,
    );
    return Future.value(true);
  }

  @override
  Future<bool> clear() async {
    await getSecureStorage().deleteAll();
    return Future.value(true);
  }

  @override
  Future<bool> containsKey(String key) {
    return getSecureStorage().containsKey(
      key: key,
    );
  }

  @override
  Future<FlutterSecureStorage> get getSharedPreferences =>
      Future.value(getSecureStorage());

  @override
  Future<List<String>?> getStringList(String key) {
    // TODO: implement getStringList
    throw UnimplementedError();
  }

  @override
  Future<void> reload() {
    // TODO: implement reload
    throw UnimplementedError();
  }

  @override
  Future<bool> setStringList(String key, List<String> value) {
    // TODO: implement setStringList
    throw UnimplementedError();
  }
}

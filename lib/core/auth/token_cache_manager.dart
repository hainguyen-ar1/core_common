import 'package:com_common/core/store/shared_preferences.dart';

class TokenCacheManager {
  final CommonSharedPreferences _appPrefs;
  TokenCacheManager(this._appPrefs);
  Future<bool> saveToken(String token) {
    return _appPrefs.setString('${CacheManagerKey.token}', token);
  }

  Future<bool> saveRefreshToken(String token) {
    return _appPrefs.setString('${CacheManagerKey.refreshToken}', token);
  }

  Future<String?> getToken() {
    return _appPrefs.getString('${CacheManagerKey.token}');
  }

  Future<String?> getRefreshToken() {
    return _appPrefs.getString('${CacheManagerKey.refreshToken}');
  }

  Future<bool> removeToken() {
    return _appPrefs.remove('${CacheManagerKey.token}');
  }

  Future<bool> removeRefreshToken() {
    return _appPrefs.remove('${CacheManagerKey.refreshToken}');
  }
}

enum CacheManagerKey { token, refreshToken }

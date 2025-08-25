import 'package:com_common/core/auth/token_cache_manager.dart';
import 'package:com_common/core/store/shared_preferences.dart';

class AuthManager extends TokenCacheManager {
  AuthManager({required CommonSharedPreferences appPrefs}) : super(appPrefs);

  Future<List<bool>> logOut() async {
    return await Future.wait<bool>([
      removeToken(),
      removeRefreshToken(),
    ]);
  }

  Future<List<bool>> loggedIn({
    String? token,
    String? refreshToken,
  }) async {
    return await Future.wait<bool>(
        [saveToken(token ?? ''), saveRefreshToken(refreshToken ?? '')]);
  }

  Future<bool> isLogin() async {
    String? token = await getToken();
    return token != null && token.isNotEmpty;
  }
}

import 'package:com_common/core/store/shared_preferences.dart';

class AppCommonSharedPreferences {
  final CommonSharedPreferences sharedPreferences;
  AppCommonSharedPreferences({required this.sharedPreferences});

  Future<void> setPermission(bool permission) {
    return sharedPreferences.setBool('permission', permission);
  }

  Future<bool?> getPermission() {
    return sharedPreferences.getBool('permission');
  }

  Future<String?> getShoppingSessionId() {
    return sharedPreferences.getString('shoppingSessionId');
  }

  Future<void> setShoppingSessionId(String sessionId) {
    return sharedPreferences.setString('shoppingSessionId', sessionId);
  }

  Future<String?> getBuyNowShoppingSessionId() {
    return sharedPreferences.getString('buynowShoppingSessionId');
  }

  Future<void> setBuyNowShoppingSessionId(String sessionId) {
    return sharedPreferences.setString('buynowShoppingSessionId', sessionId);
  }

  Future<int?> getShoppingSessionExpireTime() {
    return sharedPreferences.getInt('shoppingSessionExpireTime');
  }

  Future<void> setShoppingSessionExpireTime(int shoppingSessionExpireTime) {
    return sharedPreferences.setInt(
        'shoppingSessionExpireTime', shoppingSessionExpireTime);
  }

  Future<void> setUsername(String username) {
    return sharedPreferences.setString('username', username);
  }

  Future<String?> getUsername() {
    return sharedPreferences.getString('username');
  }

  Future<void> setRememberMe(bool rememberMe) {
    return sharedPreferences.setBool('remember_me', rememberMe);
  }

  Future<bool?> getRememberMe() {
    return sharedPreferences.getBool('remember_me');
  }

  Future<void> setOnboarded(bool isOnboarded) {
    return sharedPreferences.setBool('isOnboarded', isOnboarded);
  }

  Future<bool?> getOnboarded() {
    return sharedPreferences.getBool('isOnboarded');
  }

  Future<int?> getSelectedStudent() {
    return sharedPreferences.getInt('selectedStudentId');
  }

  Future<void> setSelectedStudent(int selectedStudentId) {
    return sharedPreferences.setInt('selectedStudentId', selectedStudentId);
  }

  Future<void> setViewTutorial(bool isViewTutorial) {
    return sharedPreferences.setBool('isViewTutorial', isViewTutorial);
  }

  Future<bool?> getViewTutorial() {
    return sharedPreferences.getBool('isViewTutorial');
  }

  Future<void> setPassword(String username) {
    return sharedPreferences.setString('password', username);
  }

  Future<String?> getPassword() {
    return sharedPreferences.getString('password');
  }

  Future<String?> getFCMToken() {
    return sharedPreferences.getString('FCMToken');
  }

  Future<void> setFCMToken(String token) {
    return sharedPreferences.setString('FCMToken', token);
  }

  Future<String?> getMGEmail() {
    return sharedPreferences.getString('MGEmail');
  }

  Future<void> setMGEmail(String mail) {
    return sharedPreferences.setString('MGEmail', mail);
  }

  Future<void> setLocale(String locale) {
    return sharedPreferences.setString('locale', locale);
  }

  Future<String?> getLocale() {
    return sharedPreferences.getString('locale');
  }

  Future<void> setRole(String role) {
    return sharedPreferences.setString('role', role);
  }

  Future<String?> getRole() {
    return sharedPreferences.getString('role');
  }

  Future<void> setDefaultAddress(String id) {
    return sharedPreferences.setString('defaultAddresssId', id);
  }

  Future<String?> getDefaultAddress() {
    return sharedPreferences.getString('defaultAddresssId');
  }

  Future<bool> canSignViaBiometric() async {
    final account = await getUsername();
    final password = await getPassword();
    // final canAuthBiometric = await isAuthBiometric();
    return (account?.isNotEmpty == true && password?.isNotEmpty == true);
  }

  Future<void> setAuthBiometric(bool isBiometric) {
    return sharedPreferences.setBool('isBiometric', isBiometric);
  }

  Future<bool> isAuthBiometric() async {
    return await sharedPreferences.getBool('isBiometric') ?? false;
  }

  Future<void> setBlockOtpDateTime(String reason, String dateTime) {
    return sharedPreferences.setString(
        '${reason}_BLOCK_DEVICE_UNTIL_DATE', dateTime);
  }

  Future<String?> getBlockOtpDateTime(String reason) {
    return sharedPreferences.getString('${reason}_BLOCK_DEVICE_UNTIL_DATE');
  }

  Future<bool> clear() {
    return sharedPreferences.clear();
  }

  Future<String?> getMGUserId() {
    return sharedPreferences.getString('MGUserId');
  }

  Future<void> setMGUserId(String id) {
    return sharedPreferences.setString('MGUserId', id);
  }

  Future<String?> getMGOrgId() {
    return sharedPreferences.getString('MGOrgId');
  }

  Future<void> setMGOrgId(String id) {
    return sharedPreferences.setString('MGOrgId', id);
  }

  Future<String?> getReadedEvent() {
    return sharedPreferences.getString('readedEvent');
  }

  Future<void> setReadedEvent(String value) {
    return sharedPreferences.setString('readedEvent', value);
  }

  Future<String?> getRouteByNotification() {
    return sharedPreferences.getString('routeByNotification');
  }

  Future<void> setRouteByNotification(String value) {
    return sharedPreferences.setString('routeByNotification', value);
  }
}

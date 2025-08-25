import 'package:com_network/network.dart';

import 'common_shared_preferences.dart';

class ResponseServerMegaTestIterceptor extends Interceptor {
  // final AuthManager auth;
  ResponseServerMegaTestIterceptor(this.appSharedPreferences);
  final AppCommonSharedPreferences appSharedPreferences;
  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      options.headers.addAll(await _setupTokenHeaders());
      super.onRequest(options, handler);
    } catch (e) {
      if (e is DioException) {
        handler.reject(e);
      } else {
        handler.reject(DioException(
            requestOptions: options, type: DioExceptionType.unknown, error: e));
      }
    }
  }

  Future<Map<String, dynamic>> _setupTokenHeaders() async {
    // return {};
    String userId = await appSharedPreferences.getMGUserId() ?? '';
    String orgID = await appSharedPreferences.getMGOrgId() ?? '';

    return <String, dynamic>{'userId': userId, 'Organizationid': orgID};
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.data?['status'] == '99') {
      handler.reject(BadRequestException(
        DioException(
          requestOptions: response.requestOptions,
          response: response,
        ),
      ));
    } else {
      handler.next(response);
    }
  }
}

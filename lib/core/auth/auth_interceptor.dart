// ignore_for_file: deprecated_member_use
import 'dart:developer';

import 'package:com_common/core/store/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:com_common/core/auth/auth_manager.dart';

Map<String, dynamic> setupAuthHeaders(String? token, String lang) {
  Map<String, dynamic> headers = {};
  if (token != null) {
    headers['Authorization'] = 'Bearer $token';
    headers['language'] = lang;
  }
  return headers;
}

class AuthInterceptor extends QueuedInterceptorsWrapper {
  final CommonSharedPreferences appPrefs;
  final AuthManager auth;
  final Dio dio;
  final Future Function()? refreshToken;

  AuthInterceptor(this.auth, this.dio, this.refreshToken, this.appPrefs);

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      options.headers.addAll(await _setupTokenHeaders());
      options.headers.addAll(await _setupTokenHeaders());
      super.onRequest(options, handler);
    } catch (e) {
      if (e is DioError) {
        handler.reject(e);
      } else {
        handler.reject(DioError(
            requestOptions: options, type: DioErrorType.unknown, error: e));
      }
    }
  }

  Future<Map<String, dynamic>> _setupTokenHeaders() async {
    final token = await auth.getToken();
    final lang = await appPrefs.getString('locale') ?? 'en';
    return setupAuthHeaders(token, lang);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    if (refreshToken != null && _isUnAuthorized(err)) {
      //catch the 401 here https://github.com/flutterchina/dio/blob/develop/example/lib/queued_interceptor_crsftoken.dart
      // _lockDio();
      final requestOptions = err.requestOptions;
      try {
        log('Refreshing token ${requestOptions.path}');
        await refreshToken?.call();
        log('Refreshing token success ${requestOptions.path}');
      } catch (e) {
        log('Refreshing token fail ${requestOptions.path}');
        // _unlockDio();
        handler.next(_get401DioError(requestOptions, e));
        return;
      }
      requestOptions.headers.addAll(await _setupTokenHeaders());
      // _unlockDio();
      try {
        requestOptions.headers['Authorization'] =
            'Bearer ${await auth.getToken()}';
        //retry request
        log('Retrying request ${requestOptions.path}');
        final response = await Dio(dio.options).fetch(requestOptions);
        log('Retrying request success ${requestOptions.path}');
        handler.resolve(response);
      } catch (e) {
        log('Retrying request fail ${requestOptions.path}');
        handler.next(_get401DioError(requestOptions, e));
      }
    } else {
      super.onError(err, handler);
    }
  }

  DioError _get401DioError(RequestOptions requestOptions, Object e) {
    return DioError(
        requestOptions: requestOptions,
        type: DioErrorType.badResponse,
        response: Response(
          statusCode: 401,
          data: {'error': 'Unauthorized'},
          requestOptions: requestOptions,
        ),
        error: e);
  }

  bool _isUnAuthorized(DioError err) {
    try {
      return (err.response?.statusCode == 401 ||
          err.response?.statusCode == 403 ||
          err.error?.toString().toLowerCase().contains('unauthorized') == true);
    } catch (e) {
      return false;
    }
  }

  // void _unlockDio() {
  //   dio.unlock();
  //   dio.interceptors.responseLock.unlock();
  //   dio.interceptors.errorLock.unlock();
  // }

  // void _lockDio() {
  //   dio.lock();
  //   dio.interceptors.responseLock.lock();
  //   dio.interceptors.errorLock.lock();
  // }
}

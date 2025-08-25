import 'dart:developer';
import 'package:com_common/core/store/shared_preferences.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter/foundation.dart';
import 'package:com_common/core/environment_configuration.dart';
import 'package:com_common/core/auth/auth_interceptor.dart';
import 'package:com_common/core/auth/auth_manager.dart';
import 'package:com_common/core/certificate_pinning_interceptor.dart';
import 'package:com_common/core/dio_to_curl_interceptor.dart';
import 'package:com_common/core/proxy_helper.dart';
import 'package:com_network/network.dart';

Dio setupCoreDio(String baseUrl,
    {Function(Dio)? moreConfig,
    Future<dynamic> Function(String?)? refreshToken}) {
  final dio = createCoreDio(baseUrl);
  moreConfig?.call(dio);
  if (kDebugMode) {
    dio.interceptors.add(LogInterceptor(logPrint: (Object logM) {
      log(logM.toString());
    }));
    dio.interceptors.add(Dio2CurlInterceptor());
  }
  final cacheStore = MemCacheStore(maxSize: 10485760, maxEntrySize: 1048576);
  dio.interceptors.add(
    DioCacheInterceptor(
        options: CacheOptions(store: cacheStore, policy: CachePolicy.noCache)),
  );
  dio.interceptors.add(DioErrorInterceptors());
  if (ProxyHelper.isProxyEnabled) {
    dio.httpClientAdapter = HttpProxyAdapter(
      ipAddr: ProxyHelper.proxyHost,
      port: ProxyHelper.proxyPort,
    );
  }
  return dio;
}

Dio setupDio(
    {required AuthManager auth,
    required AppConfigModel configModel,
    required CommonSharedPreferences appPrefs,
    Future<dynamic> Function()? refreshToken}) {
  final dio = setupCoreDio(
    configModel.baseUrl,
    moreConfig: (dio) {
      final sslConfig = configModel.additionalConfig['sslCertificatePinning']
          as Map<String, dynamic>?;
      _setupSSLCerPinning(dio, sslConfig);
      if (configModel.environment == CoreEnvironment.test) {
//TODO setup alice
      }
      dio.interceptors.add(AuthInterceptor(auth, dio, refreshToken, appPrefs));
    },
  );
  return dio;
}

Dio createCoreDio(String baseUrl) {
  final dio = Dio();
  dio.options.baseUrl = baseUrl;
  dio.options.connectTimeout = const Duration(seconds: 30); //30s
  dio.options.receiveTimeout = const Duration(seconds: 30);
  dio.options.contentType = 'application/json';
  dio.options.headers.putIfAbsent('lang', () => 'vi');
  dio.options.headers.putIfAbsent('Accept', () => 'application/json');
  return dio;
}

_setupSSLCerPinning(Dio dio, Map<String, dynamic>? sslConfig) {
  if (sslConfig != null) {
    final allowedSHAFingerprints =
        (sslConfig['sha256'] as List<String>?); // certificate content
    if (allowedSHAFingerprints != null && allowedSHAFingerprints.isNotEmpty) {
      dio.interceptors.add(CertificatePinningInterceptor(
          allowedSHAFingerprints: allowedSHAFingerprints, timeout: 30000));
    }
  }
}

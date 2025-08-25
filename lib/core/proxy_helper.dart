import 'package:com_common/core/environment_configuration.dart';

class ProxyHelper {
  static const _proxyKey = 'proxy';
  static const _proxyHostKey = 'proxyHost';
  static const _proxyPortKey = 'proxyPort';
  static const _isProxyKey = 'isProxy';
  static const _defaultProxyHost = 'localhost';
  static const _defaultProxyPort = 8888;

  static bool get isProxyEnabled {
    final proxyConfig = AppConfigModel.instance.additionalConfig[_proxyKey];
    return proxyConfig != null && proxyConfig[_isProxyKey] == true;
  }

  static String get proxyHost {
    final proxyConfig = AppConfigModel.instance.additionalConfig[_proxyKey];
    if (proxyConfig != null && proxyConfig[_proxyHostKey] != null) {
      return proxyConfig[_proxyHostKey];
    }
    return _defaultProxyHost;
  }

  static int get proxyPort {
    final proxyConfig = AppConfigModel.instance.additionalConfig[_proxyKey];
    if (proxyConfig != null && proxyConfig[_proxyPortKey] != null) {
      return proxyConfig[_proxyPortKey];
    }
    return _defaultProxyPort;
  }

  static void updateProxySetting(
      String proxyHost, int proxyPort, bool isProxy) {
    AppConfigModel.instance.addMoreAdditionalConfig(_proxyKey, {
      _proxyHostKey: proxyHost,
      _proxyPortKey: proxyPort,
      _isProxyKey: isProxy,
    });
  }
}

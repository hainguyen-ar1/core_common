enum CoreEnvironment { dev, test, demo, auto, production }

extension AppEnvironmentExtension on String {
  CoreEnvironment stringToEnvironment() {
    return CoreEnvironment.values.firstWhere(
        (e) => e.toString() == 'AppEnvironment.$this',
        orElse: () => CoreEnvironment.dev);
  }
}

extension AppEnvironmentString on CoreEnvironment {
  String environmentToString() {
    return toString().split('.').last;
  }

  String get appName {
    return '[${environmentToString()}] Parent';
  }

  bool isAutomation() {
    return environmentToString().contains('auto');
  }
}

class AppConfigModel {
  Map<String, dynamic> _config = {};
  Map<String, dynamic> _additionalConfig = {};

  AppConfigModel init(
      {required Map<String, dynamic> config,
      Map<String, dynamic> additionalConfig = const {}}) {
    _config = {..._config, ...config};
    _additionalConfig = {..._additionalConfig, ...additionalConfig};
    return this;
  }

  String get appName => _config['appName'] ?? 'Lending';

  CoreEnvironment get environment =>
      (_config['environment'] as String?)?.stringToEnvironment() ??
      CoreEnvironment.test;

  String get baseUrl => _config['baseUrl'] ?? '';
  String get onepayPaymentCallback => _config['uniformPaymentCallback'] ?? '';

  Map<String, dynamic> get additionalConfig => _additionalConfig;
  Map<String, dynamic> get config => _config;

  Map<String, dynamic> addMoreAdditionalConfig(String key, Map value) {
    value.removeWhere((key, value) => value == null);
    final map = <String, Object>{...value};
    _additionalConfig[key] = map;
    return _additionalConfig;
  }

  AppConfigModel._privateConstructor();

  static final AppConfigModel instance = AppConfigModel._privateConstructor();
}

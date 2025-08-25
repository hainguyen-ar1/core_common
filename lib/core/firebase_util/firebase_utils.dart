import 'dart:async';
import 'dart:developer';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
// import 'dart:io' show Platform;

import 'package:com_common/core/firebase_util/local_notification_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class FirebaseUtils {
  static RemoteMessage? message;
  static StreamController<RemoteMessage> onMessage =
      StreamController.broadcast();

  static Future<void> initFirebase(
      {String? name,
      FirebaseOptions? options,
      bool isEnableRemoteConfig = true}) async {
    await Firebase.initializeApp(name: name, options: options);

    if (isEnableRemoteConfig) {
      final FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;
      await remoteConfig.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 5),
        minimumFetchInterval: const Duration(minutes: 1),
      ));
      await remoteConfig.fetchAndActivate();
      RemoteConfigValue(null, ValueSource.valueStatic);
    }

    // Pass all uncaught errors from the framework to Crashlytics.

    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
    FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    // FirebaseRemoteConfig.instance.app
  }

  @pragma('vm:entry-point')
  static Future<void> onBackgroundMessage(RemoteMessage message) async {
    log('->>>>>>>>>>>>>>>>>onBackgroundMessage - $message');
    debugPrint('->>>>>>>>>>>>>>>>>onBackgroundMessage - $message');
  }

  static void setUpFCMMessage(
    Function(String?) onReceiverFCMToken, {
    Function(NotificationResponse)? onSelectNotification,
    Function(RemoteMessage message)? onReceiveMessage,
    Function(RemoteMessage message)? onMessageOpenedApp,
    Future<void> Function(RemoteMessage message)? onReceiveBackgroundMessage,
  }) async {
    LocalNotificationService.initialize(
        onSelectNotification: onSelectNotification);
    FirebaseMessaging.onBackgroundMessage(
        onReceiveBackgroundMessage ?? onBackgroundMessage);
    FirebaseMessaging.onMessage.listen(
      (message) async {
        onMessage.add(message);
        debugPrint('onMessage - ${message.notification}');
        if (onReceiveMessage != null) {
          onReceiveMessage.call(message);
        } else {
          LocalNotificationService.showNotificationOnForeground(message);
        }
      },
    );

    FirebaseMessaging.onMessageOpenedApp.listen((message) async {
      FirebaseUtils.message = message;
      onMessageOpenedApp?.call(message);
    });

    final token = await FirebaseMessaging.instance.getToken();
    onReceiverFCMToken(token);
    debugPrint('token: ${token ?? ''}');

    FirebaseMessaging.instance.onTokenRefresh.listen((token) async {
      debugPrint('token refresh: $token');
      onReceiverFCMToken(token);
    });
  }

  static Future requestNotificationPermissions() async {
    await FirebaseUtils.initFirebase();
    FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
  }

  static String getString(String key) {
    return FirebaseRemoteConfig.instance.getString(key);
  }

  static int getInt(String key) {
    return FirebaseRemoteConfig.instance.getInt(key);
  }

  static bool getBool(String key) {
    return FirebaseRemoteConfig.instance.getBool(key);
  }

  static double getDouble(String key) {
    return FirebaseRemoteConfig.instance.getDouble(key);
  }
}

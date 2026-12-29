import 'dart:async';
import 'dart:io';

import 'package:Cliamizer/CommonUtils/preference/Prefs.dart';
import 'package:Cliamizer/network/api/network_api.dart';
import 'package:Cliamizer/network/network_util.dart';
import 'package:Cliamizer/ui/notification_screen/NotificationScreen.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Push notifications: channel, showing them while the app is open, opening
/// the Notifications screen on tap, and keeping the server's copy of this
/// phone's push token up to date.
class LocalNotification {
  LocalNotification._();

  /// Set on MaterialApp, so a tapped notification can open a screen.
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  /// Also the default channel in AndroidManifest.xml, so messages received in
  /// the background use it too (sound + banner).
  static const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'pushnotificationapp',
    'Push Notification App Channel',
    description: 'This channel is used for important notifications.',
    importance: Importance.high,
  );

  static bool _mainReady = false;

  /// A notification was tapped before the main screen was open.
  static bool _openWhenReady = false;

  static Future<void> initialize() async {
    try {
      await _plugin.initialize(
        const InitializationSettings(
          android: AndroidInitializationSettings('@drawable/ic_notification'),
          // Permission is requested by FirebaseMessaging in main().
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
        onDidReceiveNotificationResponse: (_) => _openNotifications(),
      );
      await _plugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);

      final messaging = FirebaseMessaging.instance;
      // iOS shows the banner itself while the app is open.
      await messaging.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);

      FirebaseMessaging.onMessage.listen(createAndDisplayNotification);
      FirebaseMessaging.onMessageOpenedApp.listen((_) => _openNotifications());
      messaging.onTokenRefresh.listen((token) => syncToken(token: token));
      // The app was closed and a notification tap started it: a push from the
      // server, or one shown by this class earlier.
      final launch = await _plugin.getNotificationAppLaunchDetails();
      if (await messaging.getInitialMessage() != null || (launch?.didNotificationLaunchApp ?? false)) {
        _openNotifications();
      }
    } catch (e) {
      debugPrint('Notifications setup failed: $e');
    }
  }

  /// Android does not show pushes while the app is open, so show them here.
  static Future<void> createAndDisplayNotification(RemoteMessage message) async {
    if (!Platform.isAndroid) return;
    final title = message.notification?.title ?? message.data['title']?.toString();
    final body = message.notification?.body ?? message.data['body']?.toString();
    if ((title ?? '').isEmpty && (body ?? '').isEmpty) return;
    try {
      await _plugin.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            channel.id,
            channel.name,
            channelDescription: channel.description,
            importance: Importance.high,
            priority: Priority.high,
            color: const Color(0xFFE94033),
            styleInformation: BigTextStyleInformation(body ?? ''),
          ),
        ),
        payload: message.data['id']?.toString(),
      );
    } catch (e) {
      debugPrint('Could not show notification: $e');
    }
  }

  /// Called by the main screen once a logged-in user is in the app.
  static void onMainScreenReady() {
    _mainReady = true;
    syncToken();
    if (_openWhenReady) _openNotifications();
  }

  static Future<void> _openNotifications() async {
    if (!_mainReady || navigatorKey.currentState == null) {
      _openWhenReady = true;
      return;
    }
    _openWhenReady = false;
    if (!await Prefs.isLogin) return;
    navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => NotificationScreen()));
  }

  static bool _syncing = false;

  /// Waits between the tries of [syncToken].
  static const List<Duration> _retryDelays = [
    Duration(seconds: 5),
    Duration(seconds: 20),
    Duration(seconds: 60),
  ];

  /// Sends this phone's push token to the server: after login, on every start
  /// and when Firebase renews it. Never throws. Firebase often fails for a
  /// moment (SERVICE_NOT_AVAILABLE: Google services or the network are not
  /// ready), so it tries again a few times; the next start tries again too.
  static Future<void> syncToken({String? token}) async {
    if (_syncing) return;
    _syncing = true;
    try {
      for (var i = 0; !await _trySync(token) && i < _retryDelays.length; i++) {
        await Future.delayed(_retryDelays[i]);
      }
    } finally {
      _syncing = false;
    }
  }

  /// False when it failed and is worth another try.
  static Future<bool> _trySync(String? token) async {
    try {
      final fcm = token ?? await FirebaseMessaging.instance.getToken();
      if (fcm == null) return false;
      final userToken = await Prefs.getUserToken;
      // Prefs returns the text 'null' when nothing is saved.
      if (!await Prefs.isLogin || userToken.isEmpty || userToken == 'null') return true;
      await DioUtils().getDio().post(
            Api.fcmToken,
            data: {'token': fcm},
            options: Options(headers: {'Authorization': 'Bearer $userToken'}),
          );
      return true;
    } catch (e) {
      debugPrint('Could not send push token: $e');
      return false;
    }
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../utils/app_logger.dart';
import '../utils/navigation.dart';

/// Local notifications + event handling (rubric item 8).
///
/// Provides: runtime notification permission, instant notifications,
/// one-off scheduled reminders (zoned), a recurring daily beauty tip, and
/// tap -> in-app navigation event handling via [rootNavigatorKey].
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  static const String _tag = 'Notifications';
  static const String _channelId = 'glam_ai_general';
  static const String _channelName = 'Glam AI Notifications';
  static const String _tipChannelId = 'glam_ai_daily_tips';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    try {
      tzdata.initializeTimeZones();
      // Relative scheduling (now + delay) is timezone-agnostic, so UTC as the
      // local zone is a safe default. See README for setting the real zone.
      tz.setLocalLocation(tz.getLocation('Etc/UTC'));

      const androidInit =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosInit = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );

      await _plugin.initialize(
        const InitializationSettings(android: androidInit, iOS: iosInit),
        onDidReceiveNotificationResponse: _onTap,
      );
      _initialized = true;
      AppLogger.i('NotificationService initialised', tag: _tag);
    } catch (e, s) {
      AppLogger.e('Notification init failed',
          tag: _tag, error: e, stackTrace: s);
    }
  }

  /// Requests OS notification permission (Android 13+ / iOS). Returns true if
  /// granted. The Android runtime permission is also covered by
  /// PermissionService; this is the plugin-native request.
  Future<bool> requestPermission() async {
    if (kIsWeb) return false;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) {
        final granted = await android.requestNotificationsPermission();
        AppLogger.i('Android notification permission: $granted', tag: _tag);
        return granted ?? false;
      }
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) {
        final granted = await ios.requestPermissions(
            alert: true, badge: true, sound: true);
        return granted ?? false;
      }
      return false;
    } catch (e) {
      AppLogger.w('requestPermission failed: $e', tag: _tag);
      return false;
    }
  }

  NotificationDetails get _generalDetails => const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: 'General alerts from Glam AI',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      );

  NotificationDetails get _tipDetails => const NotificationDetails(
        android: AndroidNotificationDetails(
          _tipChannelId,
          'Daily Beauty Tips',
          channelDescription: 'A fresh beauty tip every day',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(),
      );

  Future<void> showInstant({
    required String title,
    required String body,
    String? payload,
    int id = 1,
  }) async {
    if (!_initialized) await init();
    await _plugin.show(id, title, body, _generalDetails, payload: payload);
    AppLogger.d('Shown notification: $title', tag: _tag);
  }

  /// One-off reminder after [delay] (demonstrates zoned scheduling).
  Future<void> scheduleReminder({
    required Duration delay,
    required String title,
    required String body,
    String? payload,
    int id = 2,
  }) async {
    if (!_initialized) await init();
    final when = tz.TZDateTime.now(tz.local).add(delay);
    try {
      await _plugin.zonedSchedule(
        id,
        title,
        body,
        when,
        _generalDetails,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: payload,
      );
      AppLogger.i('Scheduled reminder for $when', tag: _tag);
    } catch (e) {
      // Falls back to an instant notification if exact scheduling is blocked.
      AppLogger.w('zonedSchedule failed ($e); showing instant instead',
          tag: _tag);
      await showInstant(title: title, body: body, payload: payload, id: id);
    }
  }

  /// Recurring daily beauty tip (no exact-alarm permission required).
  Future<void> startDailyTips() async {
    if (!_initialized) await init();
    try {
      await _plugin.periodicallyShow(
        100,
        '💄 Daily Beauty Tip',
        'Open Glam AI for today\'s personalised beauty tip!',
        RepeatInterval.daily,
        _tipDetails,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: 'beauty_tips',
      );
      AppLogger.i('Daily beauty tips scheduled', tag: _tag);
    } catch (e) {
      AppLogger.w('Failed to schedule daily tips: $e', tag: _tag);
    }
  }

  Future<void> cancelAll() => _plugin.cancelAll();

  /// Tap event handler: routes to the relevant screen by payload.
  static void _onTap(NotificationResponse response) {
    final payload = response.payload;
    AppLogger.i('Notification tapped, payload=$payload', tag: _tag);
    if (payload == null || payload.isEmpty) return;
    final nav = rootNavigatorKey.currentState;
    if (nav == null) return;
    switch (payload) {
      case 'beauty_tips':
        nav.pushNamed('/beauty_tips');
        break;
      case 'products':
        nav.pushNamed('/products');
        break;
      default:
        nav.pushNamed('/home');
    }
  }
}

import 'dart:io';

import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_native_timezone/flutter_native_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  late String _notificationEvaluationMessage;
  late String _notificationDeadlineMessage;

  Future<void> init(BuildContext context) async {
    _notificationEvaluationMessage = L10n.of(
      context,
    )!.notification_evaluation_message;
    _notificationDeadlineMessage = L10n.of(
      context,
    )!.notification_deadline_message;

    // TimeZoneの初期化
    tz.initializeTimeZones();
    final timeZoneName = await FlutterNativeTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneName));

    // iOS 初期設定
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    // 全体の初期設定
    const InitializationSettings initializationSettings =
        InitializationSettings(
          // android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    await _flutterLocalNotificationsPlugin.initialize(
      // 初期設定
      settings: initializationSettings,
    );
  }

  Future<bool> requestPermissions() async {
    var result = false;
    if (Platform.isIOS) {
      result =
          await _flutterLocalNotificationsPlugin
              .resolvePlatformSpecificImplementation<
                IOSFlutterLocalNotificationsPlugin
              >()
              ?.requestPermissions(alert: true, badge: true, sound: true) ??
          false;
    }
    return result;
  }

  /// 次回の評価時期のスケージュール
  Future<void> setEvaluationNotification(
    int notifyId,
    int targetNum,
    DateTime notificationDate,
  ) async {
    await _setNotificationSchedule(
      notifyId,
      targetNum,
      notificationDate,
      _notificationEvaluationMessage,
    );
  }

  /// 最終判断日のスケージュール
  Future<void> setFinalJudgeNotification(
    int notifyId,
    int targetNum,
    DateTime deadlineDt,
  ) async {
    await _setNotificationSchedule(
      notifyId,
      targetNum,
      deadlineDt,
      _notificationDeadlineMessage,
    );
  }

  /// 次回の評価時期のスケージュール
  Future<void> _setNotificationSchedule(
    int id,
    int targetNum,
    DateTime notificationDate,
    String message,
  ) async {
    if (!await requestPermissions()) {
      // 許可を得られなかった場合はスルー
      return;
    }

    if (notificationDate.compareTo(DateTime.now()) < 0) {
      // 指定された通知日が過去の場合はスルー
      return;
    }

    // iOS 用のスタイル情報
    const iosNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      // android: androidNotificationDetails,
      iOS: iosNotificationDetails,
    );

    await _flutterLocalNotificationsPlugin.zonedSchedule(
      id: id,
      title: 'Buy Pause ($targetNum)',
      body: message,
      scheduledDate: tz.TZDateTime.from(notificationDate, tz.local),
      notificationDetails: notificationDetails,
      androidScheduleMode: AndroidScheduleMode.inexact,
    );
  }

  /// 全通知を削除する。
  Future<void> cancelAllNotification() async {
    await _flutterLocalNotificationsPlugin.cancelAll();
  }
}

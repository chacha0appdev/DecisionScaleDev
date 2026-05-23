import 'dart:async';
import 'dart:convert';

import 'package:decision_scale/repository/application_info.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 各種設定関連クラス。
class PreferenceUtil {
  static final String appSharedKey = 'AppSharedKey';
  static final Color themeColor = Color(0xFF000044);
  static ApplicationInfo? appInfo;

  /// 初期化処理
  static Future<void> init() async {
    appInfo ??= await getApplicationInfo();
  }

  /// ApplicationInfoを取得する。
  static Future<ApplicationInfo> getApplicationInfo() async {
    var sharedPreferences = SharedPreferencesAsync();
    var jsonText = await sharedPreferences.getString(appSharedKey);
    if (jsonText == null) {
      return ApplicationInfo(
        language: '',
        needPinLock: false,
        isNotification: true,
      );
    }
    var jsonValue = json.decode(jsonText);
    try {
      return ApplicationInfo.fromJson(jsonValue);
    } catch (e) {
      // 例外が発生した場合は初期値を返す
      return ApplicationInfo(
        language: '',
        needPinLock: false,
        isNotification: true,
      );
    }
  }

  /// ApplicationInfoを保存する。
  static Future<void> saveApplicationInfo() async {
    var sharedPreferences = SharedPreferencesAsync();
    await sharedPreferences.setString(appSharedKey, json.encode(appInfo!));
  }
}

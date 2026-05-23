import 'dart:ui';

import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/repository/preference_util.dart';
import 'package:flutter/material.dart';

/// Localeサービス
class LocalesService {
  /// 英語,日本語,中国語（簡体字）,中国語（繁体字）,韓国語,ドイツ語,フランス語,スペイン語,アラビア語,ヒンディー語,ポルトガル語
  /// サポート言語
  static List<Locale> supportedLocales = const [
    Locale('en'),
    Locale('ja'),
    Locale('zh'),
    Locale('zh', 'TW'),
    Locale('ko'),
    Locale('de'),
    Locale('fr'),
    Locale('es'),
    Locale('ar'),
    Locale('hi'),
    Locale('pt'),
  ];

  // 適用するLocale
  Locale? applyLocale;
  // 言語設定変更有無
  static bool hasLanguageChange = false;

  /// サポート対象言語返却
  static List<String> getSupportedLanguages(BuildContext context) {
    var supportedLanguages = L10n.of(context)!.supportedLanguages.split(',');

    return supportedLanguages.sublist(0, supportedLocales.length);
  }

  // 現在適用中の言語コードから表示用言語文字を取得する。
  String getLanguageText(BuildContext context) {
    var supportedLanguages = getSupportedLanguages(context);
    var index = supportedLocales.indexOf(applyLocale!);
    return supportedLanguages[index];
  }

  /// 適用するLocaleを取得
  Future<void> initLocale() async {
    var currentLanguage = '';
    var appInfo = PreferenceUtil.appInfo!;
    if (appInfo.language.isNotEmpty) {
      // アプリ設定から現在の言語を取得
      currentLanguage = appInfo.language;
    } else {
      // 端末情報から現在の言語を取得
      final currentLocale = PlatformDispatcher.instance.locale;
      currentLanguage = currentLocale.languageCode;
      if (currentLocale.countryCode != null) {
        // countryCode付きのコードがサポート対象になければ、languageCodeまでで設定
        var fullCode = '${currentLanguage}_${currentLocale.countryCode}';
        if (supportedLocales.any((target) {
          return fullCode == '${target.languageCode}_${target.countryCode}';
        })) {
          currentLanguage = fullCode;
        }
      }
    }

    // マッチするサポート言語なら対象のLocaleを取得。マッチしないなら英語のLocaleを取得。
    applyLocale = supportedLocales.firstWhere((target) {
      var targetLanguage = target.languageCode;
      if (target.countryCode != null) {
        targetLanguage += '_${target.countryCode}';
        return targetLanguage == currentLanguage;
      } else {
        if (currentLanguage.contains('_')) {
          return false;
        }
        return currentLanguage.startsWith(target.languageCode);
      }
    }, orElse: () => supportedLocales.first);

    // AppInfoに言語が未登録時、AppInfoに登録する
    if (appInfo.language.isNotEmpty) {
      var language = applyLocale!.languageCode;
      if (applyLocale!.countryCode != null) {
        language += '_${applyLocale!.countryCode}';
      }
      appInfo.language = language;
      await PreferenceUtil.saveApplicationInfo();
    }
  }

  /// 言語設定の保存
  Future<void> saveLanguage(String language) async {
    var appInfo = PreferenceUtil.appInfo!;
    appInfo.language = language;
    await PreferenceUtil.saveApplicationInfo();
    hasLanguageChange = true;
  }
}

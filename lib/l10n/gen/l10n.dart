import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'l10n_ar.dart';
import 'l10n_de.dart';
import 'l10n_en.dart';
import 'l10n_es.dart';
import 'l10n_fr.dart';
import 'l10n_hi.dart';
import 'l10n_ja.dart';
import 'l10n_ko.dart';
import 'l10n_pt.dart';
import 'l10n_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n? of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n);
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @supportedLanguages.
  ///
  /// In ja, this message translates to:
  /// **'英語,日本語,中国語（簡体字）,中国語（繁体字）,韓国語,ドイツ語,フランス語,スペイン語,アラビア語,ヒンディー語,ポルトガル語'**
  String get supportedLanguages;

  /// No description provided for @ok.
  ///
  /// In ja, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @create.
  ///
  /// In ja, this message translates to:
  /// **'作成'**
  String get create;

  /// No description provided for @save.
  ///
  /// In ja, this message translates to:
  /// **'保存'**
  String get save;

  /// No description provided for @next.
  ///
  /// In ja, this message translates to:
  /// **'次へ'**
  String get next;

  /// No description provided for @register.
  ///
  /// In ja, this message translates to:
  /// **'登録'**
  String get register;

  /// No description provided for @decision.
  ///
  /// In ja, this message translates to:
  /// **'決定'**
  String get decision;

  /// No description provided for @add.
  ///
  /// In ja, this message translates to:
  /// **'追加'**
  String get add;

  /// No description provided for @cancel.
  ///
  /// In ja, this message translates to:
  /// **'キャンセル'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In ja, this message translates to:
  /// **'閉じる'**
  String get close;

  /// No description provided for @clear.
  ///
  /// In ja, this message translates to:
  /// **'クリア'**
  String get clear;

  /// No description provided for @on.
  ///
  /// In ja, this message translates to:
  /// **'ON'**
  String get on;

  /// No description provided for @off.
  ///
  /// In ja, this message translates to:
  /// **'OFF'**
  String get off;

  /// No description provided for @bg_color_title.
  ///
  /// In ja, this message translates to:
  /// **'背景色'**
  String get bg_color_title;

  /// No description provided for @language_title.
  ///
  /// In ja, this message translates to:
  /// **'言語'**
  String get language_title;

  /// No description provided for @bio_auth_title.
  ///
  /// In ja, this message translates to:
  /// **'生体認証'**
  String get bio_auth_title;

  /// No description provided for @complete_date.
  ///
  /// In ja, this message translates to:
  /// **'完了日'**
  String get complete_date;

  /// No description provided for @uncompleted.
  ///
  /// In ja, this message translates to:
  /// **'未完了'**
  String get uncompleted;

  /// No description provided for @selectLanguage_message.
  ///
  /// In ja, this message translates to:
  /// **'言語を選択してください。'**
  String get selectLanguage_message;

  /// No description provided for @notification_setting.
  ///
  /// In ja, this message translates to:
  /// **'通知設定'**
  String get notification_setting;

  /// No description provided for @notification_setting_confirm.
  ///
  /// In ja, this message translates to:
  /// **'評価時期や決断日をお知らせする通知の設定を{onOrOff}にします。\nよろしいですか？'**
  String notification_setting_confirm(Object onOrOff);

  /// No description provided for @input_required_error.
  ///
  /// In ja, this message translates to:
  /// **'入力してください。'**
  String get input_required_error;

  /// No description provided for @step_title.
  ///
  /// In ja, this message translates to:
  /// **'ステップ{num}'**
  String step_title(Object num);

  /// No description provided for @add_item_description1.
  ///
  /// In ja, this message translates to:
  /// **'どんな決断ですか？\n選択肢を入力してください。'**
  String get add_item_description1;

  /// No description provided for @add_item_description2.
  ///
  /// In ja, this message translates to:
  /// **'何がこの決断に影響していますか？\n理由を入力してください。'**
  String get add_item_description2;

  /// No description provided for @add_item_description3.
  ///
  /// In ja, this message translates to:
  /// **'時間をかけて、気持ちを整理します。\n決断日と見直す頻度を設定してください。'**
  String get add_item_description3;

  /// No description provided for @item_title.
  ///
  /// In ja, this message translates to:
  /// **'例：転職するかどうか'**
  String get item_title;

  /// No description provided for @item_decision_a_title.
  ///
  /// In ja, this message translates to:
  /// **'例：転職する'**
  String get item_decision_a_title;

  /// No description provided for @item_decision_b_title.
  ///
  /// In ja, this message translates to:
  /// **'例：今の仕事を続ける'**
  String get item_decision_b_title;

  /// No description provided for @item_reasons_validation_message.
  ///
  /// In ja, this message translates to:
  /// **'理由は3〜5個入力してください。'**
  String get item_reasons_validation_message;

  /// No description provided for @add_item_deadline_title.
  ///
  /// In ja, this message translates to:
  /// **'決断日'**
  String get add_item_deadline_title;

  /// No description provided for @add_item_evaluation_frequency_title.
  ///
  /// In ja, this message translates to:
  /// **'見直す頻度'**
  String get add_item_evaluation_frequency_title;

  /// No description provided for @add_item_evaluation_frequency_suffix.
  ///
  /// In ja, this message translates to:
  /// **'日に1回の評価'**
  String get add_item_evaluation_frequency_suffix;

  /// No description provided for @evaluation_frequency_error.
  ///
  /// In ja, this message translates to:
  /// **'{day}日以内で設定して下さい。'**
  String evaluation_frequency_error(Object day);

  /// No description provided for @next_evaluation_date.
  ///
  /// In ja, this message translates to:
  /// **'次回評価日：{date}'**
  String next_evaluation_date(Object date);

  /// No description provided for @deadline_date.
  ///
  /// In ja, this message translates to:
  /// **'決断日：{date}'**
  String deadline_date(Object date);

  /// No description provided for @aOrb.
  ///
  /// In ja, this message translates to:
  /// **'決断結果：{aOrB, plural, =1 {A} =2 {B} other{}}'**
  String aOrb(num aOrB);

  /// No description provided for @recommend_evaluation_frequency.
  ///
  /// In ja, this message translates to:
  /// **'決断日までに、5回ほど振り返れる頻度がおすすめです。\n目安として、{day}日に1回の評価になります。'**
  String recommend_evaluation_frequency(Object day);

  /// No description provided for @consider_item_num_over_error.
  ///
  /// In ja, this message translates to:
  /// **'管理しやすくするため、古い項目を削除などして、項目を100個以内に整理してください。'**
  String get consider_item_num_over_error;

  /// No description provided for @delete_consider_item_confirm.
  ///
  /// In ja, this message translates to:
  /// **'この項目を削除します。よろしいですか？'**
  String get delete_consider_item_confirm;

  /// No description provided for @view_consider_item_evaluation_rate_title.
  ///
  /// In ja, this message translates to:
  /// **'現在の気持ち'**
  String get view_consider_item_evaluation_rate_title;

  /// No description provided for @view_consider_reason_title.
  ///
  /// In ja, this message translates to:
  /// **'この決断に影響する理由と現在の気持ち'**
  String get view_consider_reason_title;

  /// No description provided for @evaluation_texts.
  ///
  /// In ja, this message translates to:
  /// **'A寄り/ややA寄り/中立/ややB寄り/B寄り'**
  String get evaluation_texts;

  /// No description provided for @evaluation_transition.
  ///
  /// In ja, this message translates to:
  /// **'気持ちの変遷(%)'**
  String get evaluation_transition;

  /// No description provided for @evaluation_title.
  ///
  /// In ja, this message translates to:
  /// **'今日はどちらに傾いていますか？'**
  String get evaluation_title;

  /// No description provided for @aOrbTitle.
  ///
  /// In ja, this message translates to:
  /// **'ここまで考えた上で、どうしますか？'**
  String get aOrbTitle;

  /// No description provided for @aOrbSubTitle.
  ///
  /// In ja, this message translates to:
  /// **'どちらを選んでも、あなたの判断です。'**
  String get aOrbSubTitle;

  /// No description provided for @aOrbSelection.
  ///
  /// In ja, this message translates to:
  /// **'A/B'**
  String get aOrbSelection;

  /// No description provided for @decision_message.
  ///
  /// In ja, this message translates to:
  /// **'お疲れさまでした。\n{index, plural, =0 {この判断が、あなたにとって良い時間につながりますように。} =1 {ここまで考えて出した答えです。\nきっと、あなたにとって意味のある選択です。} =2 {少し立ち止まった時間も、判断の一部です。\nその選択に、幸がありますように。} other{}}'**
  String decision_message(num index);

  /// No description provided for @notification_evaluation_message.
  ///
  /// In ja, this message translates to:
  /// **'設定した振り返りのタイミングです。\n今の気持ちを記録してみませんか。'**
  String get notification_evaluation_message;

  /// No description provided for @notification_deadline_message.
  ///
  /// In ja, this message translates to:
  /// **'設定した決断日になりました。'**
  String get notification_deadline_message;

  /// No description provided for @title_pin_lock.
  ///
  /// In ja, this message translates to:
  /// **'鍵の設定'**
  String get title_pin_lock;

  /// No description provided for @pin_input_title.
  ///
  /// In ja, this message translates to:
  /// **'鍵解除コード入力'**
  String get pin_input_title;

  /// No description provided for @forgot_pin_title.
  ///
  /// In ja, this message translates to:
  /// **'鍵解除コードを忘れた場合'**
  String get forgot_pin_title;

  /// No description provided for @pin_length.
  ///
  /// In ja, this message translates to:
  /// **'コード桁数'**
  String get pin_length;

  /// No description provided for @pin_verify_title.
  ///
  /// In ja, this message translates to:
  /// **'鍵解除コードを入力してください。'**
  String get pin_verify_title;

  /// No description provided for @pin_register_title.
  ///
  /// In ja, this message translates to:
  /// **'登録する鍵解除コードを入力してください。'**
  String get pin_register_title;

  /// No description provided for @pin_confirm_title.
  ///
  /// In ja, this message translates to:
  /// **'確認のため、再度同じコードを入力してください。'**
  String get pin_confirm_title;

  /// No description provided for @pin_require_message.
  ///
  /// In ja, this message translates to:
  /// **'鍵解除コードがまだ登録されていません。\n登録をしますか？'**
  String get pin_require_message;

  /// No description provided for @pin_confirm_error.
  ///
  /// In ja, this message translates to:
  /// **'コードが違います。最初から登録し直してください。'**
  String get pin_confirm_error;

  /// No description provided for @pin_verify_error.
  ///
  /// In ja, this message translates to:
  /// **'コードが違います。'**
  String get pin_verify_error;

  /// No description provided for @pin_delete_confirm.
  ///
  /// In ja, this message translates to:
  /// **'鍵解除コードを削除します。\nただし、今まで入力した決断事項は全て削除されます。\n本当に削除しますか？'**
  String get pin_delete_confirm;

  /// No description provided for @pin_delete_complete.
  ///
  /// In ja, this message translates to:
  /// **'鍵解除コードの削除が完了しました。\n続けて新しい鍵解除コードを登録してください。'**
  String get pin_delete_complete;

  /// No description provided for @top_hint_url.
  ///
  /// In ja, this message translates to:
  /// **'https://chacha0appdev.github.io/DecisionScale/hint/top/jp/'**
  String get top_hint_url;

  /// No description provided for @item_hint_url.
  ///
  /// In ja, this message translates to:
  /// **'https://chacha0appdev.github.io/DecisionScale/hint/item/jp/'**
  String get item_hint_url;

  /// No description provided for @about_url.
  ///
  /// In ja, this message translates to:
  /// **'https://chacha0appdev.github.io/DecisionScale/hint/about/jp/about.md'**
  String get about_url;

  /// No description provided for @ua_url.
  ///
  /// In ja, this message translates to:
  /// **'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_ja.md'**
  String get ua_url;

  /// No description provided for @pp_url.
  ///
  /// In ja, this message translates to:
  /// **'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_ja.md'**
  String get pp_url;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'ja',
    'ko',
    'pt',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return L10nZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return L10nAr();
    case 'de':
      return L10nDe();
    case 'en':
      return L10nEn();
    case 'es':
      return L10nEs();
    case 'fr':
      return L10nFr();
    case 'hi':
      return L10nHi();
    case 'ja':
      return L10nJa();
    case 'ko':
      return L10nKo();
    case 'pt':
      return L10nPt();
    case 'zh':
      return L10nZh();
  }

  throw FlutterError(
    'L10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

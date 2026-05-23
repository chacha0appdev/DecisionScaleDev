// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class L10nJa extends L10n {
  L10nJa([String locale = 'ja']) : super(locale);

  @override
  String get supportedLanguages =>
      '英語,日本語,中国語（簡体字）,中国語（繁体字）,韓国語,ドイツ語,フランス語,スペイン語,アラビア語,ヒンディー語,ポルトガル語';

  @override
  String get ok => 'OK';

  @override
  String get create => '作成';

  @override
  String get save => '保存';

  @override
  String get next => '次へ';

  @override
  String get register => '登録';

  @override
  String get decision => '決定';

  @override
  String get add => '追加';

  @override
  String get cancel => 'キャンセル';

  @override
  String get close => '閉じる';

  @override
  String get clear => 'クリア';

  @override
  String get on => 'ON';

  @override
  String get off => 'OFF';

  @override
  String get bg_color_title => '背景色';

  @override
  String get language_title => '言語';

  @override
  String get bio_auth_title => '生体認証';

  @override
  String get complete_date => '完了日';

  @override
  String get uncompleted => '未完了';

  @override
  String get selectLanguage_message => '言語を選択してください。';

  @override
  String get notification_setting => '通知設定';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return '評価時期や決断日をお知らせする通知の設定を$onOrOffにします。\nよろしいですか？';
  }

  @override
  String get input_required_error => '入力してください。';

  @override
  String step_title(Object num) {
    return 'ステップ$num';
  }

  @override
  String get add_item_description1 => 'どんな決断ですか？\n選択肢を入力してください。';

  @override
  String get add_item_description2 => '何がこの決断に影響していますか？\n理由を入力してください。';

  @override
  String get add_item_description3 => '時間をかけて、気持ちを整理します。\n決断日と見直す頻度を設定してください。';

  @override
  String get item_title => '例：転職するかどうか';

  @override
  String get item_decision_a_title => '例：転職する';

  @override
  String get item_decision_b_title => '例：今の仕事を続ける';

  @override
  String get item_reasons_validation_message => '理由は3〜5個入力してください。';

  @override
  String get add_item_deadline_title => '決断日';

  @override
  String get add_item_evaluation_frequency_title => '見直す頻度';

  @override
  String get add_item_evaluation_frequency_suffix => '日に1回の評価';

  @override
  String evaluation_frequency_error(Object day) {
    return '$day日以内で設定して下さい。';
  }

  @override
  String next_evaluation_date(Object date) {
    return '次回評価日：$date';
  }

  @override
  String deadline_date(Object date) {
    return '決断日：$date';
  }

  @override
  String aOrb(num aOrB) {
    String _temp0 = intl.Intl.pluralLogic(
      aOrB,
      locale: localeName,
      other: '',
      two: 'B',
      one: 'A',
    );
    return '決断結果：$_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return '決断日までに、5回ほど振り返れる頻度がおすすめです。\n目安として、$day日に1回の評価になります。';
  }

  @override
  String get consider_item_num_over_error =>
      '管理しやすくするため、古い項目を削除などして、項目を100個以内に整理してください。';

  @override
  String get delete_consider_item_confirm => 'この項目を削除します。よろしいですか？';

  @override
  String get view_consider_item_evaluation_rate_title => '現在の気持ち';

  @override
  String get view_consider_reason_title => 'この決断に影響する理由と現在の気持ち';

  @override
  String get evaluation_texts => 'A寄り/ややA寄り/中立/ややB寄り/B寄り';

  @override
  String get evaluation_transition => '気持ちの変遷(%)';

  @override
  String get evaluation_title => '今日はどちらに傾いていますか？';

  @override
  String get aOrbTitle => 'ここまで考えた上で、どうしますか？';

  @override
  String get aOrbSubTitle => 'どちらを選んでも、あなたの判断です。';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two: '少し立ち止まった時間も、判断の一部です。\nその選択に、幸がありますように。',
      one: 'ここまで考えて出した答えです。\nきっと、あなたにとって意味のある選択です。',
      zero: 'この判断が、あなたにとって良い時間につながりますように。',
    );
    return 'お疲れさまでした。\n$_temp0';
  }

  @override
  String get notification_evaluation_message =>
      '設定した振り返りのタイミングです。\n今の気持ちを記録してみませんか。';

  @override
  String get notification_deadline_message => '設定した決断日になりました。';

  @override
  String get title_pin_lock => '鍵の設定';

  @override
  String get pin_input_title => '鍵解除コード入力';

  @override
  String get forgot_pin_title => '鍵解除コードを忘れた場合';

  @override
  String get pin_length => 'コード桁数';

  @override
  String get pin_verify_title => '鍵解除コードを入力してください。';

  @override
  String get pin_register_title => '登録する鍵解除コードを入力してください。';

  @override
  String get pin_confirm_title => '確認のため、再度同じコードを入力してください。';

  @override
  String get pin_require_message => '鍵解除コードがまだ登録されていません。\n登録をしますか？';

  @override
  String get pin_confirm_error => 'コードが違います。最初から登録し直してください。';

  @override
  String get pin_verify_error => 'コードが違います。';

  @override
  String get pin_delete_confirm =>
      '鍵解除コードを削除します。\nただし、今まで入力した決断事項は全て削除されます。\n本当に削除しますか？';

  @override
  String get pin_delete_complete => '鍵解除コードの削除が完了しました。\n続けて新しい鍵解除コードを登録してください。';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/jp/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/jp/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/jp/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_ja.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_ja.md';
}

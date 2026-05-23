// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class L10nZh extends L10n {
  L10nZh([String locale = 'zh']) : super(locale);

  @override
  String get supportedLanguages =>
      '英语,日语,简体中文,繁體中文,韩语,德语,法语,西班牙语,阿拉伯语,印地语,葡萄牙语';

  @override
  String get ok => '确定';

  @override
  String get create => '创建';

  @override
  String get save => '保存';

  @override
  String get next => '下一步';

  @override
  String get register => '注册';

  @override
  String get decision => '决定';

  @override
  String get add => '添加';

  @override
  String get cancel => '取消';

  @override
  String get close => '关闭';

  @override
  String get clear => '清除';

  @override
  String get on => '开启';

  @override
  String get off => '关闭';

  @override
  String get bg_color_title => '背景颜色';

  @override
  String get language_title => '语言';

  @override
  String get bio_auth_title => '生物识别认证';

  @override
  String get complete_date => '完成日期';

  @override
  String get uncompleted => '未完成';

  @override
  String get selectLanguage_message => '请选择语言。';

  @override
  String get notification_setting => '通知设置';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return '将评估时间和决策期限的通知设置为$onOrOff。\n可以吗？';
  }

  @override
  String get input_required_error => '请输入内容。';

  @override
  String step_title(Object num) {
    return '步骤 $num';
  }

  @override
  String get add_item_description1 => '你正在为什么事情做决定？\n请输入你的选项。';

  @override
  String get add_item_description2 => '有哪些因素正在影响这个决定？\n请输入你的理由。';

  @override
  String get add_item_description3 => '请慢慢整理你的想法。\n请设置决策日期和回顾频率。';

  @override
  String get item_title => '例如：是否换工作';

  @override
  String get item_decision_a_title => '例如：换工作';

  @override
  String get item_decision_b_title => '例如：继续现在的工作';

  @override
  String get item_reasons_validation_message => '请输入3到5个理由。';

  @override
  String get add_item_deadline_title => '决策日期';

  @override
  String get add_item_evaluation_frequency_title => '回顾频率';

  @override
  String get add_item_evaluation_frequency_suffix => '次 / 天';

  @override
  String evaluation_frequency_error(Object day) {
    return '请设置在 $day 天以内。';
  }

  @override
  String next_evaluation_date(Object date) {
    return '下次回顾日期：$date';
  }

  @override
  String deadline_date(Object date) {
    return '决策日期：$date';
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
    return '决策结果：$_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return '建议设置在决策日期前大约能回顾5次的频率。\n作为参考，可以每 $day 天回顾一次。';
  }

  @override
  String get consider_item_num_over_error =>
      '为了便于管理，请在必要时删除旧项目，并将项目数量控制在100个以内。';

  @override
  String get delete_consider_item_confirm => '要删除此项目吗？\n确定吗？';

  @override
  String get view_consider_item_evaluation_rate_title => '当前倾向';

  @override
  String get view_consider_reason_title => '理由与当前感受';

  @override
  String get evaluation_texts => '倾向A/稍微倾向A/中立/稍微倾向B/倾向B';

  @override
  String get evaluation_transition => '情绪变化 (%)';

  @override
  String get evaluation_title => '今天你更倾向于哪一边？';

  @override
  String get aOrbTitle => '经过认真思考后，你会选择哪一个？';

  @override
  String get aOrbSubTitle => '无论选择哪一个，这都是你自己的决定。';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two: '即使是停下来犹豫的时间，也是决策的一部分。\n愿你的选择带来幸福。',
      one: '这是你经过深思熟虑后得到的答案。\n这一定是对你有意义的选择。',
      zero: '愿这个决定能带给你有意义的时光。',
    );
    return '辛苦了。\n$_temp0';
  }

  @override
  String get notification_evaluation_message => '到了你预定的回顾时间。\n要记录一下现在的感受吗？';

  @override
  String get notification_deadline_message => '你设定的决策日期已到。';

  @override
  String get title_pin_lock => '锁定设置';

  @override
  String get pin_input_title => '输入解锁代码';

  @override
  String get forgot_pin_title => '忘记了解锁代码？';

  @override
  String get pin_length => '代码位数';

  @override
  String get pin_verify_title => '请输入解锁代码。';

  @override
  String get pin_register_title => '请输入新的解锁代码进行注册。';

  @override
  String get pin_confirm_title => '为确认，请再次输入相同的代码。';

  @override
  String get pin_require_message => '尚未注册解锁代码。\n是否现在设置？';

  @override
  String get pin_confirm_error => '代码不一致。请重新开始注册。';

  @override
  String get pin_verify_error => '代码不正确。';

  @override
  String get pin_delete_confirm => '解锁代码将被删除。\n但至今记录的所有决定事项也会被删除。\n确定要删除吗？';

  @override
  String get pin_delete_complete => '解锁代码已删除。\n请继续注册新的解锁代码。';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/zh/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/zh/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/zh/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_zh.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_zh.md';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class L10nZhTw extends L10nZh {
  L10nZhTw() : super('zh_TW');

  @override
  String get supportedLanguages =>
      '英文,日文,簡體中文,繁體中文,韓文,德文,法文,西班牙文,阿拉伯文,印地文,葡萄牙文';

  @override
  String get ok => '確定';

  @override
  String get create => '建立';

  @override
  String get save => '儲存';

  @override
  String get next => '下一步';

  @override
  String get register => '註冊';

  @override
  String get decision => '決定';

  @override
  String get add => '新增';

  @override
  String get cancel => '取消';

  @override
  String get close => '關閉';

  @override
  String get clear => '清除';

  @override
  String get on => '開啟';

  @override
  String get off => '關閉';

  @override
  String get bg_color_title => '背景顏色';

  @override
  String get language_title => '語言';

  @override
  String get bio_auth_title => '生物辨識驗證';

  @override
  String get complete_date => '完成日期';

  @override
  String get uncompleted => '未完成';

  @override
  String get selectLanguage_message => '請選擇語言。';

  @override
  String get notification_setting => '通知設定';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return '將評估時間與決策期限的通知設為$onOrOff。\n可以嗎？';
  }

  @override
  String get input_required_error => '請輸入內容。';

  @override
  String step_title(Object num) {
    return '步驟 $num';
  }

  @override
  String get add_item_description1 => '你正在為什麼事情做決定？\n請輸入你的選項。';

  @override
  String get add_item_description2 => '有哪些因素正在影響這個決定？\n請輸入你的理由。';

  @override
  String get add_item_description3 => '請慢慢整理你的想法。\n請設定決策日期與回顧頻率。';

  @override
  String get item_title => '例如：是否換工作';

  @override
  String get item_decision_a_title => '例如：換工作';

  @override
  String get item_decision_b_title => '例如：繼續目前的工作';

  @override
  String get item_reasons_validation_message => '請輸入3到5個理由。';

  @override
  String get add_item_deadline_title => '決策日期';

  @override
  String get add_item_evaluation_frequency_title => '回顧頻率';

  @override
  String get add_item_evaluation_frequency_suffix => '次 / 天';

  @override
  String evaluation_frequency_error(Object day) {
    return '請設定在 $day 天以內。';
  }

  @override
  String next_evaluation_date(Object date) {
    return '下次回顧日期：$date';
  }

  @override
  String deadline_date(Object date) {
    return '決策日期：$date';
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
    return '決策結果：$_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return '建議設定在決策日期前大約能回顧5次的頻率。\n作為參考，可以每 $day 天回顧一次。';
  }

  @override
  String get consider_item_num_over_error =>
      '為了方便管理，請在必要時刪除舊項目，並將項目數量控制在100個以內。';

  @override
  String get delete_consider_item_confirm => '要刪除此項目嗎？\n確定嗎？';

  @override
  String get view_consider_item_evaluation_rate_title => '目前傾向';

  @override
  String get view_consider_reason_title => '理由與目前感受';

  @override
  String get evaluation_texts => '傾向A/稍微傾向A/中立/稍微傾向B/傾向B';

  @override
  String get evaluation_transition => '情緒變化 (%)';

  @override
  String get evaluation_title => '今天你比較傾向哪一邊？';

  @override
  String get aOrbTitle => '經過仔細思考後，你會選擇哪一個？';

  @override
  String get aOrbSubTitle => '無論選擇哪一個，這都是你自己的決定。';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two: '即使是停下來煩惱的時間，也是決策的一部分。\n願你的選擇帶來幸福。',
      one: '這是你經過深思熟慮後得到的答案。\n這一定是對你有意義的選擇。',
      zero: '願這個決定能帶給你有意義的時光。',
    );
    return '辛苦了。\n$_temp0';
  }

  @override
  String get notification_evaluation_message => '到了你預定的回顧時間。\n要記錄一下現在的感受嗎？';

  @override
  String get notification_deadline_message => '你設定的決策日期已到。';

  @override
  String get title_pin_lock => '鎖定設定';

  @override
  String get pin_input_title => '輸入解鎖代碼';

  @override
  String get forgot_pin_title => '忘記了解鎖代碼？';

  @override
  String get pin_length => '代碼長度';

  @override
  String get pin_verify_title => '請輸入解鎖代碼。';

  @override
  String get pin_register_title => '請輸入新的解鎖代碼以進行註冊。';

  @override
  String get pin_confirm_title => '為了確認，請再次輸入相同的代碼。';

  @override
  String get pin_require_message => '尚未註冊解鎖代碼。\n是否要現在設定？';

  @override
  String get pin_confirm_error => '代碼不一致。請重新註冊。';

  @override
  String get pin_verify_error => '代碼錯誤。';

  @override
  String get pin_delete_confirm => '解鎖代碼將被刪除。\n但至今記錄的所有決定事項也會被刪除。\n確定要刪除嗎？';

  @override
  String get pin_delete_complete => '解鎖代碼已刪除。\n請繼續註冊新的解鎖代碼。';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/zh_TW/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/zh_TW/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/zh_TW/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_zh_TW.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_zh_TW.md';
}

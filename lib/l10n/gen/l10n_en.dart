// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get supportedLanguages =>
      'English,Japanese,Simplified Chinese,Traditional Chinese,Korean,German,French,Spanish,Arabic,Hindi,Portuguese';

  @override
  String get ok => 'OK';

  @override
  String get create => 'Create';

  @override
  String get save => 'Save';

  @override
  String get next => 'Next';

  @override
  String get register => 'Register';

  @override
  String get decision => 'Decision';

  @override
  String get add => 'Add';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get clear => 'Clear';

  @override
  String get on => 'ON';

  @override
  String get off => 'OFF';

  @override
  String get bg_color_title => 'Background Color';

  @override
  String get language_title => 'Language';

  @override
  String get bio_auth_title => 'Biometric Authentication';

  @override
  String get complete_date => 'Completed Date';

  @override
  String get uncompleted => 'Incomplete';

  @override
  String get selectLanguage_message => 'Please select a language.';

  @override
  String get notification_setting => 'Notification Settings';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return 'Turn $onOrOff notifications for evaluation timing and decision deadlines.\nIs that okay?';
  }

  @override
  String get input_required_error => 'Please enter a value.';

  @override
  String step_title(Object num) {
    return 'Step $num';
  }

  @override
  String get add_item_description1 =>
      'What are you deciding?\nPlease enter your options.';

  @override
  String get add_item_description2 =>
      'What is influencing this decision?\nPlease enter your reasons.';

  @override
  String get add_item_description3 =>
      'Take your time to organize your thoughts.\nPlease set a decision date and review frequency.';

  @override
  String get item_title => 'e.g. Whether to change jobs';

  @override
  String get item_decision_a_title => 'e.g. Change jobs';

  @override
  String get item_decision_b_title => 'e.g. Stay in current job';

  @override
  String get item_reasons_validation_message => 'Please enter 3 to 5 reasons.';

  @override
  String get add_item_deadline_title => 'Decision Date';

  @override
  String get add_item_evaluation_frequency_title => 'Review Frequency';

  @override
  String get add_item_evaluation_frequency_suffix => 'evaluation per day';

  @override
  String evaluation_frequency_error(Object day) {
    return 'Please set within $day days.';
  }

  @override
  String next_evaluation_date(Object date) {
    return 'Next Review Date: $date';
  }

  @override
  String deadline_date(Object date) {
    return 'Decision Date: $date';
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
    return 'Decision Result: $_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return 'A frequency that lets you reflect about 5 times before the decision date is recommended.\nAs a guideline, this would be one review every $day days.';
  }

  @override
  String get consider_item_num_over_error =>
      'To keep things manageable, please organize your items to within 100 by deleting older ones if necessary.';

  @override
  String get delete_consider_item_confirm => 'Delete this item?\nAre you sure?';

  @override
  String get view_consider_item_evaluation_rate_title => 'Current Leaning';

  @override
  String get view_consider_reason_title => 'Reasons and Current Feelings';

  @override
  String get evaluation_texts =>
      'Leaning toward A/Slightly toward A/Neutral/Slightly toward B/Leaning toward B';

  @override
  String get evaluation_transition => 'Feeling Changes (%)';

  @override
  String get evaluation_title => 'Which way are you leaning today?';

  @override
  String get aOrbTitle => 'After thinking it through, what will you choose?';

  @override
  String get aOrbSubTitle => 'Whichever you choose, it is your decision.';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two:
          'Even the time you spent pausing was part of the decision.\nMay your choice bring you happiness.',
      one:
          'This is the answer you reached after careful thought.\nSurely, it is a meaningful choice for you.',
      zero: 'May this decision lead you to meaningful moments.',
    );
    return 'Good work.\n$_temp0';
  }

  @override
  String get notification_evaluation_message =>
      'It’s time for your scheduled reflection.\nWould you like to record how you feel right now?';

  @override
  String get notification_deadline_message =>
      'Your scheduled decision date has arrived.';

  @override
  String get title_pin_lock => 'Lock Settings';

  @override
  String get pin_input_title => 'Enter Unlock Code';

  @override
  String get forgot_pin_title => 'Forgot your unlock code?';

  @override
  String get pin_length => 'Code Length';

  @override
  String get pin_verify_title => 'Please enter your unlock code.';

  @override
  String get pin_register_title => 'Enter a new unlock code to register.';

  @override
  String get pin_confirm_title =>
      'For confirmation, please enter the same code again.';

  @override
  String get pin_require_message =>
      'No unlock code has been registered yet.\nWould you like to set one?';

  @override
  String get pin_confirm_error =>
      'The codes do not match. Please start over and register again.';

  @override
  String get pin_verify_error => 'The code is incorrect.';

  @override
  String get pin_delete_confirm =>
      'El código de desbloqueo será eliminado.\nSin embargo, todas las decisiones registradas hasta ahora también se eliminarán.\n¿Está seguro?';

  @override
  String get pin_delete_complete =>
      'The unlock code has been deleted.\nPlease register a new unlock code.';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/en/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/en/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/en/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_en.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_en.md';
}

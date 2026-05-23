// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class L10nKo extends L10n {
  L10nKo([String locale = 'ko']) : super(locale);

  @override
  String get supportedLanguages =>
      '영어,일본어,중국어(간체),중국어(번체),한국어,독일어,프랑스어,스페인어,아랍어,힌디어,포르투갈어';

  @override
  String get ok => '확인';

  @override
  String get create => '생성';

  @override
  String get save => '저장';

  @override
  String get next => '다음';

  @override
  String get register => '등록';

  @override
  String get decision => '결정';

  @override
  String get add => '추가';

  @override
  String get cancel => '취소';

  @override
  String get close => '닫기';

  @override
  String get clear => '지우기';

  @override
  String get on => '켜기';

  @override
  String get off => '끄기';

  @override
  String get bg_color_title => '배경 색상';

  @override
  String get language_title => '언어';

  @override
  String get bio_auth_title => '생체 인증';

  @override
  String get complete_date => '완료 날짜';

  @override
  String get uncompleted => '미완료';

  @override
  String get selectLanguage_message => '언어를 선택해 주세요.';

  @override
  String get notification_setting => '알림 설정';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return '평가 시점 및 결정 기한 알림을 $onOrOff으로 설정합니다.\n괜찮으신가요?';
  }

  @override
  String get input_required_error => '값을 입력해 주세요.';

  @override
  String step_title(Object num) {
    return '단계 $num';
  }

  @override
  String get add_item_description1 => '무엇에 대해 결정하려고 하나요?\n선택지를 입력해 주세요.';

  @override
  String get add_item_description2 => '이 결정에 영향을 주는 것은 무엇인가요?\n이유를 입력해 주세요.';

  @override
  String get add_item_description3 =>
      '천천히 생각을 정리해 보세요.\n결정 날짜와 돌아보기 주기를 설정해 주세요.';

  @override
  String get item_title => '예: 이직할지 여부';

  @override
  String get item_decision_a_title => '예: 이직하기';

  @override
  String get item_decision_b_title => '예: 현재 직장에 남기';

  @override
  String get item_reasons_validation_message => '3~5개의 이유를 입력해 주세요.';

  @override
  String get add_item_deadline_title => '결정 날짜';

  @override
  String get add_item_evaluation_frequency_title => '돌아보기 주기';

  @override
  String get add_item_evaluation_frequency_suffix => '회 / 일';

  @override
  String evaluation_frequency_error(Object day) {
    return '$day일 이내로 설정해 주세요.';
  }

  @override
  String next_evaluation_date(Object date) {
    return '다음 돌아보기 날짜: $date';
  }

  @override
  String deadline_date(Object date) {
    return '결정 날짜: $date';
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
    return '결정 결과: $_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return '결정 날짜 전까지 약 5번 정도 돌아볼 수 있는 주기를 추천합니다.\n기준으로는 $day일마다 한 번씩 돌아보는 정도입니다.';
  }

  @override
  String get consider_item_num_over_error =>
      '관리하기 쉽도록 필요 시 오래된 항목을 삭제하여 100개 이내로 정리해 주세요.';

  @override
  String get delete_consider_item_confirm => '이 항목을 삭제할까요?\n정말 삭제하시겠습니까?';

  @override
  String get view_consider_item_evaluation_rate_title => '현재 마음의 방향';

  @override
  String get view_consider_reason_title => '이유와 현재 감정';

  @override
  String get evaluation_texts => 'A 쪽에 가까움/A 쪽으로 약간 기움/중립/B 쪽으로 약간 기움/B 쪽에 가까움';

  @override
  String get evaluation_transition => '감정 변화 (%)';

  @override
  String get evaluation_title => '오늘은 어느 쪽으로 마음이 기울고 있나요?';

  @override
  String get aOrbTitle => '충분히 고민한 후, 어떤 선택을 하시겠어요?';

  @override
  String get aOrbSubTitle => '어떤 선택이든, 그것은 당신 자신의 결정입니다.';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two: '멈춰 서서 고민했던 시간도 결정의 일부였습니다.\n당신의 선택이 행복으로 이어지길 바랍니다.',
      one: '충분히 고민한 끝에 도달한 답입니다.\n분명 당신에게 의미 있는 선택일 것입니다.',
      zero: '이 결정이 당신에게 의미 있는 순간으로 이어지길 바랍니다.',
    );
    return '수고하셨습니다.\n$_temp0';
  }

  @override
  String get notification_evaluation_message =>
      '예정된 돌아보기 시간입니다.\n지금의 마음을 기록해 보시겠어요?';

  @override
  String get notification_deadline_message => '설정한 결정 날짜가 되었습니다.';

  @override
  String get title_pin_lock => '잠금 설정';

  @override
  String get pin_input_title => '잠금 해제 코드 입력';

  @override
  String get forgot_pin_title => '잠금 해제 코드를 잊으셨나요?';

  @override
  String get pin_length => '코드 길이';

  @override
  String get pin_verify_title => '잠금 해제 코드를 입력해 주세요.';

  @override
  String get pin_register_title => '등록할 새로운 잠금 해제 코드를 입력해 주세요.';

  @override
  String get pin_confirm_title => '확인을 위해 동일한 코드를 다시 입력해 주세요.';

  @override
  String get pin_require_message => '아직 잠금 해제 코드가 등록되어 있지 않습니다.\n지금 설정하시겠습니까?';

  @override
  String get pin_confirm_error => '코드가 일치하지 않습니다. 다시 등록해 주세요.';

  @override
  String get pin_verify_error => '코드가 올바르지 않습니다.';

  @override
  String get pin_delete_confirm =>
      '잠금 해제 코드가 삭제됩니다.\n지금까지 입력한 모든 결정 사항도 함께 삭제됩니다.\n정말 삭제하시겠습니까?';

  @override
  String get pin_delete_complete => '잠금 해제 코드가 삭제되었습니다.\n새로운 코드를 등록해 주세요.';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/ko/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/ko/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/ko/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_ko.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_ko.md';
}

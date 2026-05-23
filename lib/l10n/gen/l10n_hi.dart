// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class L10nHi extends L10n {
  L10nHi([String locale = 'hi']) : super(locale);

  @override
  String get supportedLanguages =>
      'अंग्रेज़ी,जापानी,सरलीकृत चीनी,पारंपरिक चीनी,कोरियाई,जर्मन,फ़्रेंच,स्पेनिश,अरबी,हिंदी,पुर्तगाली';

  @override
  String get ok => 'OK';

  @override
  String get create => 'बनाएँ';

  @override
  String get save => 'सहेजें';

  @override
  String get next => 'अगला';

  @override
  String get register => 'पंजीकरण';

  @override
  String get decision => 'निर्णय';

  @override
  String get add => 'जोड़ें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get close => 'बंद करें';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get on => 'चालू';

  @override
  String get off => 'बंद';

  @override
  String get bg_color_title => 'पृष्ठभूमि का रंग';

  @override
  String get language_title => 'भाषा';

  @override
  String get bio_auth_title => 'बायोमेट्रिक प्रमाणीकरण';

  @override
  String get complete_date => 'पूर्ण होने की तिथि';

  @override
  String get uncompleted => 'अपूर्ण';

  @override
  String get selectLanguage_message => 'कृपया एक भाषा चुनें।';

  @override
  String get notification_setting => 'सूचना सेटिंग';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return 'मूल्यांकन समय और निर्णय की अंतिम तिथि के लिए सूचनाएँ $onOrOff करें।\nक्या यह ठीक है?';
  }

  @override
  String get input_required_error => 'कृपया कोई मान दर्ज करें।';

  @override
  String step_title(Object num) {
    return 'चरण $num';
  }

  @override
  String get add_item_description1 =>
      'आप किस बारे में निर्णय लेने की कोशिश कर रहे हैं?\nकृपया अपने विकल्प दर्ज करें।';

  @override
  String get add_item_description2 =>
      'इस निर्णय को कौन-सी बातें प्रभावित कर रही हैं?\nकृपया अपने कारण दर्ज करें।';

  @override
  String get add_item_description3 =>
      'आराम से अपने विचार व्यवस्थित करें।\nकृपया निर्णय की तिथि और समीक्षा की आवृत्ति सेट करें।';

  @override
  String get item_title => 'उदाहरण: नौकरी बदलनी है या नहीं';

  @override
  String get item_decision_a_title => 'उदाहरण: नौकरी बदलना';

  @override
  String get item_decision_b_title => 'उदाहरण: वर्तमान नौकरी में बने रहना';

  @override
  String get item_reasons_validation_message => 'कृपया 3 से 5 कारण दर्ज करें।';

  @override
  String get add_item_deadline_title => 'निर्णय की तिथि';

  @override
  String get add_item_evaluation_frequency_title => 'समीक्षा की आवृत्ति';

  @override
  String get add_item_evaluation_frequency_suffix => 'बार / दिन';

  @override
  String evaluation_frequency_error(Object day) {
    return 'कृपया $day दिनों के भीतर सेट करें।';
  }

  @override
  String next_evaluation_date(Object date) {
    return 'अगली समीक्षा तिथि: $date';
  }

  @override
  String deadline_date(Object date) {
    return 'निर्णय की तिथि: $date';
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
    return 'निर्णय परिणाम: $_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return 'ऐसी आवृत्ति सुझाई जाती है जिससे निर्णय तिथि से पहले लगभग 5 बार सोचने का अवसर मिले।\nमार्गदर्शन के रूप में, हर $day दिनों में एक समीक्षा उपयुक्त होगी।';
  }

  @override
  String get consider_item_num_over_error =>
      'प्रबंधन को आसान रखने के लिए, आवश्यकता होने पर पुराने आइटम हटाकर कुल आइटम 100 के भीतर रखें।';

  @override
  String get delete_consider_item_confirm =>
      'क्या आप इस आइटम को हटाना चाहते हैं?\nक्या आप सुनिश्चित हैं?';

  @override
  String get view_consider_item_evaluation_rate_title => 'वर्तमान झुकाव';

  @override
  String get view_consider_reason_title => 'कारण और वर्तमान भावनाएँ';

  @override
  String get evaluation_texts =>
      'A की ओर झुकाव/A की ओर थोड़ा झुकाव/तटस्थ/B की ओर थोड़ा झुकाव/B की ओर झुकाव';

  @override
  String get evaluation_transition => 'भावनाओं में बदलाव (%)';

  @override
  String get evaluation_title => 'आज आपका झुकाव किस ओर है?';

  @override
  String get aOrbTitle => 'अच्छी तरह सोचने के बाद, आप क्या चुनेंगे?';

  @override
  String get aOrbSubTitle => 'आप जो भी चुनें, वह आपका अपना निर्णय है।';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two:
          'रुककर सोचने में बिताया गया समय भी इस निर्णय का हिस्सा था।\nकामना है कि आपका चयन आपको खुशी दे।',
      one:
          'यह वह उत्तर है जिस तक आप गहराई से सोचने के बाद पहुँचे हैं।\nनिश्चित ही यह आपके लिए एक महत्वपूर्ण चुनाव है।',
      zero: 'कामना है कि यह निर्णय आपको अर्थपूर्ण क्षणों तक ले जाए।',
    );
    return 'बहुत अच्छा।\n$_temp0';
  }

  @override
  String get notification_evaluation_message =>
      'आपके निर्धारित चिंतन का समय हो गया है।\nक्या आप अभी अपनी भावनाएँ दर्ज करना चाहेंगे?';

  @override
  String get notification_deadline_message =>
      'आपकी निर्धारित निर्णय तिथि आ गई है।';

  @override
  String get title_pin_lock => 'लॉक सेटिंग';

  @override
  String get pin_input_title => 'अनलॉक कोड दर्ज करें';

  @override
  String get forgot_pin_title => 'क्या आपने अनलॉक कोड भूल गए?';

  @override
  String get pin_length => 'कोड की लंबाई';

  @override
  String get pin_verify_title => 'कृपया अपना अनलॉक कोड दर्ज करें।';

  @override
  String get pin_register_title => 'पंजीकरण के लिए नया अनलॉक कोड दर्ज करें।';

  @override
  String get pin_confirm_title => 'पुष्टि के लिए वही कोड फिर से दर्ज करें।';

  @override
  String get pin_require_message =>
      'अभी तक कोई अनलॉक कोड पंजीकृत नहीं है।\nक्या आप एक सेट करना चाहते हैं?';

  @override
  String get pin_confirm_error => 'कोड मेल नहीं खाते। कृपया फिर से शुरू करें।';

  @override
  String get pin_verify_error => 'कोड गलत है।';

  @override
  String get pin_delete_confirm =>
      'अनलॉक कोड हटा दिया जाएगा।\nहालाँकि, अब तक दर्ज किए गए सभी निर्णय भी हट जाएंगे।\nक्या आप निश्चित हैं?';

  @override
  String get pin_delete_complete =>
      'अनलॉक कोड हटा दिया गया है।\nकृपया नया कोड पंजीकृत करें।';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/hi/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/hi/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/hi/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_hi.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_hi.md';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class L10nAr extends L10n {
  L10nAr([String locale = 'ar']) : super(locale);

  @override
  String get supportedLanguages =>
      'الإنجليزية,اليابانية,الصينية المبسطة,الصينية التقليدية,الكورية,الألمانية,الفرنسية,الإسبانية,العربية,الهندية,البرتغالية';

  @override
  String get ok => 'موافق';

  @override
  String get create => 'إنشاء';

  @override
  String get save => 'حفظ';

  @override
  String get next => 'التالي';

  @override
  String get register => 'تسجيل';

  @override
  String get decision => 'القرار';

  @override
  String get add => 'إضافة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get close => 'إغلاق';

  @override
  String get clear => 'مسح';

  @override
  String get on => 'تشغيل';

  @override
  String get off => 'إيقاف';

  @override
  String get bg_color_title => 'لون الخلفية';

  @override
  String get language_title => 'اللغة';

  @override
  String get bio_auth_title => 'المصادقة البيومترية';

  @override
  String get complete_date => 'تاريخ الإكمال';

  @override
  String get uncompleted => 'غير مكتمل';

  @override
  String get selectLanguage_message => 'يرجى اختيار لغة.';

  @override
  String get notification_setting => 'إعدادات الإشعارات';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return 'هل تريد $onOrOff إشعارات توقيت التقييم ومواعيد القرار؟\nهل هذا مناسب؟';
  }

  @override
  String get input_required_error => 'يرجى إدخال قيمة.';

  @override
  String step_title(Object num) {
    return 'الخطوة $num';
  }

  @override
  String get add_item_description1 =>
      'ما الذي تحاول اتخاذ قرار بشأنه؟\nيرجى إدخال الخيارات المتاحة.';

  @override
  String get add_item_description2 =>
      'ما الذي يؤثر على هذا القرار؟\nيرجى إدخال الأسباب.';

  @override
  String get add_item_description3 =>
      'خذ وقتك لترتيب أفكارك.\nيرجى تحديد تاريخ القرار وتكرار المراجعة.';

  @override
  String get item_title => 'مثال: هل أغيّر وظيفتي؟';

  @override
  String get item_decision_a_title => 'مثال: تغيير الوظيفة';

  @override
  String get item_decision_b_title => 'مثال: البقاء في الوظيفة الحالية';

  @override
  String get item_reasons_validation_message => 'يرجى إدخال من 3 إلى 5 أسباب.';

  @override
  String get add_item_deadline_title => 'تاريخ القرار';

  @override
  String get add_item_evaluation_frequency_title => 'تكرار المراجعة';

  @override
  String get add_item_evaluation_frequency_suffix => 'مرة / يوم';

  @override
  String evaluation_frequency_error(Object day) {
    return 'يرجى التحديد ضمن $day أيام.';
  }

  @override
  String next_evaluation_date(Object date) {
    return 'تاريخ المراجعة التالية: $date';
  }

  @override
  String deadline_date(Object date) {
    return 'تاريخ القرار: $date';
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
    return 'نتيجة القرار: $_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return 'يُنصح بتحديد تكرار يسمح لك بالتفكير حوالي 5 مرات قبل تاريخ القرار.\nكإرشاد، يُفضل إجراء مراجعة كل $day أيام.';
  }

  @override
  String get consider_item_num_over_error =>
      'للحفاظ على سهولة الإدارة، يرجى تنظيم العناصر بحيث لا تتجاوز 100 عنصر عن طريق حذف العناصر القديمة عند الحاجة.';

  @override
  String get delete_consider_item_confirm =>
      'هل تريد حذف هذا العنصر؟\nهل أنت متأكد؟';

  @override
  String get view_consider_item_evaluation_rate_title => 'الاتجاه الحالي';

  @override
  String get view_consider_reason_title => 'الأسباب والمشاعر الحالية';

  @override
  String get evaluation_texts =>
      'أميل إلى A/أميل قليلاً إلى A/محايد/أميل قليلاً إلى B/أميل إلى B';

  @override
  String get evaluation_transition => 'تغيّر المشاعر (%)';

  @override
  String get evaluation_title => 'إلى أي خيار تميل اليوم؟';

  @override
  String get aOrbTitle => 'بعد التفكير جيدًا، ماذا ستختار؟';

  @override
  String get aOrbSubTitle => 'أيًا كان اختيارك، فهو قرارك أنت.';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two:
          'حتى الوقت الذي قضيته في التردد كان جزءًا من القرار.\nنتمنى أن يجلب لك اختيارك السعادة.',
      one:
          'هذا هو الجواب الذي وصلت إليه بعد تفكير عميق.\nبالتأكيد هو اختيار يحمل معنى بالنسبة لك.',
      zero: 'نتمنى أن يقودك هذا القرار إلى لحظات ذات معنى.',
    );
    return 'أحسنت.\n$_temp0';
  }

  @override
  String get notification_evaluation_message =>
      'حان وقت التأمل المجدول.\nهل ترغب في تسجيل شعورك الحالي؟';

  @override
  String get notification_deadline_message => 'لقد حان موعد القرار المحدد.';

  @override
  String get title_pin_lock => 'إعداد القفل';

  @override
  String get pin_input_title => 'إدخال رمز إلغاء القفل';

  @override
  String get forgot_pin_title => 'هل نسيت رمز إلغاء القفل؟';

  @override
  String get pin_length => 'طول الرمز';

  @override
  String get pin_verify_title => 'يرجى إدخال رمز إلغاء القفل.';

  @override
  String get pin_register_title => 'أدخل رمز إلغاء القفل الجديد للتسجيل.';

  @override
  String get pin_confirm_title => 'للتأكيد، يرجى إدخال نفس الرمز مرة أخرى.';

  @override
  String get pin_require_message =>
      'لم يتم تسجيل رمز إلغاء القفل بعد.\nهل ترغب في تسجيله؟';

  @override
  String get pin_confirm_error => 'الرمزان غير متطابقين. يرجى البدء من جديد.';

  @override
  String get pin_verify_error => 'الرمز غير صحيح.';

  @override
  String get pin_delete_confirm =>
      'سيتم حذف رمز إلغاء القفل.\nومع ذلك، سيتم أيضًا حذف جميع القرارات التي تم تسجيلها حتى الآن.\nهل أنت متأكد؟';

  @override
  String get pin_delete_complete =>
      'تم حذف رمز إلغاء القفل.\nيرجى تسجيل رمز جديد.';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/ar/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/ar/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/ar/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_ar.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_ar.md';
}

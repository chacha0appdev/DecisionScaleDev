// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class L10nDe extends L10n {
  L10nDe([String locale = 'de']) : super(locale);

  @override
  String get supportedLanguages =>
      'Englisch,Japanisch,Vereinfachtes Chinesisch,Traditionelles Chinesisch,Koreanisch,Deutsch,Französisch,Spanisch,Arabisch,Hindi,Portugiesisch';

  @override
  String get ok => 'OK';

  @override
  String get create => 'Erstellen';

  @override
  String get save => 'Speichern';

  @override
  String get next => 'Weiter';

  @override
  String get register => 'Registrieren';

  @override
  String get decision => 'Entscheidung';

  @override
  String get add => 'Hinzufügen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get close => 'Schließen';

  @override
  String get clear => 'Löschen';

  @override
  String get on => 'EIN';

  @override
  String get off => 'AUS';

  @override
  String get bg_color_title => 'Hintergrundfarbe';

  @override
  String get language_title => 'Sprache';

  @override
  String get bio_auth_title => 'Biometrische Authentifizierung';

  @override
  String get complete_date => 'Abschlussdatum';

  @override
  String get uncompleted => 'Unvollständig';

  @override
  String get selectLanguage_message => 'Bitte wählen Sie eine Sprache aus.';

  @override
  String get notification_setting => 'Benachrichtigungseinstellungen';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return 'Benachrichtigungen für Bewertungszeitpunkte und Entscheidungsfristen $onOrOff schalten.\nIst das in Ordnung?';
  }

  @override
  String get input_required_error => 'Bitte geben Sie einen Wert ein.';

  @override
  String step_title(Object num) {
    return 'Schritt $num';
  }

  @override
  String get add_item_description1 =>
      'Worüber versuchen Sie zu entscheiden?\nBitte geben Sie Ihre Optionen ein.';

  @override
  String get add_item_description2 =>
      'Was beeinflusst diese Entscheidung?\nBitte geben Sie Ihre Gründe ein.';

  @override
  String get add_item_description3 =>
      'Nehmen Sie sich Zeit, Ihre Gedanken zu ordnen.\nBitte legen Sie ein Entscheidungsdatum und die Häufigkeit der Überprüfung fest.';

  @override
  String get item_title => 'z. B. Ob ich den Job wechseln soll';

  @override
  String get item_decision_a_title => 'z. B. Job wechseln';

  @override
  String get item_decision_b_title => 'z. B. Im aktuellen Job bleiben';

  @override
  String get item_reasons_validation_message =>
      'Bitte geben Sie 3 bis 5 Gründe ein.';

  @override
  String get add_item_deadline_title => 'Entscheidungsdatum';

  @override
  String get add_item_evaluation_frequency_title => 'Überprüfungshäufigkeit';

  @override
  String get add_item_evaluation_frequency_suffix => 'Bewertung(en) pro Tag';

  @override
  String evaluation_frequency_error(Object day) {
    return 'Bitte innerhalb von $day Tagen festlegen.';
  }

  @override
  String next_evaluation_date(Object date) {
    return 'Nächstes Überprüfungsdatum: $date';
  }

  @override
  String deadline_date(Object date) {
    return 'Entscheidungsdatum: $date';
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
    return 'Entscheidungsergebnis: $_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return 'Es wird eine Häufigkeit empfohlen, die Ihnen etwa 5 Reflexionen vor dem Entscheidungsdatum ermöglicht.\nAls Richtwert empfiehlt sich eine Überprüfung alle $day Tage.';
  }

  @override
  String get consider_item_num_over_error =>
      'Damit alles übersichtlich bleibt, organisieren Sie Ihre Einträge bitte auf maximal 100, indem Sie bei Bedarf ältere löschen.';

  @override
  String get delete_consider_item_confirm =>
      'Diesen Eintrag löschen?\nSind Sie sicher?';

  @override
  String get view_consider_item_evaluation_rate_title => 'Aktuelle Tendenz';

  @override
  String get view_consider_reason_title => 'Gründe und aktuelle Gefühle';

  @override
  String get evaluation_texts =>
      'Tendenz zu A/Leicht zu A/Neutral/Leicht zu B/Tendenz zu B';

  @override
  String get evaluation_transition => 'Veränderung der Gefühle (%)';

  @override
  String get evaluation_title => 'Wozu tendieren Sie heute?';

  @override
  String get aOrbTitle =>
      'Wofür entscheiden Sie sich nach gründlichem Nachdenken?';

  @override
  String get aOrbSubTitle =>
      'Wie auch immer Sie sich entscheiden – es ist Ihre Entscheidung.';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two:
          'Auch die Zeit des Innehaltens und Zweifelns war Teil der Entscheidung.\nMöge Ihre Wahl Ihnen Glück bringen.',
      one:
          'Dies ist die Antwort, zu der Sie nach sorgfältigem Nachdenken gekommen sind.\nSicherlich ist es eine bedeutungsvolle Wahl für Sie.',
      zero: 'Möge diese Entscheidung Sie zu bedeutungsvollen Momenten führen.',
    );
    return 'Gute Arbeit.\n$_temp0';
  }

  @override
  String get notification_evaluation_message =>
      'Es ist Zeit für Ihre geplante Reflexion.\nMöchten Sie festhalten, wie Sie sich gerade fühlen?';

  @override
  String get notification_deadline_message =>
      'Ihr festgelegtes Entscheidungsdatum ist erreicht.';

  @override
  String get title_pin_lock => 'Sperreinstellungen';

  @override
  String get pin_input_title => 'Entsperrcode eingeben';

  @override
  String get forgot_pin_title => 'Entsperrcode vergessen?';

  @override
  String get pin_length => 'Codelänge';

  @override
  String get pin_verify_title => 'Bitte geben Sie Ihren Entsperrcode ein.';

  @override
  String get pin_register_title =>
      'Geben Sie einen neuen Entsperrcode zur Registrierung ein.';

  @override
  String get pin_confirm_title =>
      'Zur Bestätigung geben Sie bitte denselben Code erneut ein.';

  @override
  String get pin_require_message =>
      'Es wurde noch kein Entsperrcode registriert.\nMöchten Sie einen festlegen?';

  @override
  String get pin_confirm_error =>
      'Die Codes stimmen nicht überein. Bitte beginnen Sie erneut.';

  @override
  String get pin_verify_error => 'Der Code ist falsch.';

  @override
  String get pin_delete_confirm =>
      'Der Entsperrcode wird gelöscht.\nAllerdings werden auch alle bisher eingetragenen Entscheidungen gelöscht.\nSind Sie sicher?';

  @override
  String get pin_delete_complete =>
      'Der Entsperrcode wurde gelöscht.\nBitte registrieren Sie einen neuen Code.';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/de/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/de/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/de/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_de.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_de.md';
}

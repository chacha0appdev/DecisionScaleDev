// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class L10nFr extends L10n {
  L10nFr([String locale = 'fr']) : super(locale);

  @override
  String get supportedLanguages =>
      'Anglais,Japonais,Chinois simplifié,Chinois traditionnel,Coréen,Allemand,Français,Espagnol,Arabe,Hindi,Portugais';

  @override
  String get ok => 'OK';

  @override
  String get create => 'Créer';

  @override
  String get save => 'Enregistrer';

  @override
  String get next => 'Suivant';

  @override
  String get register => 'S’inscrire';

  @override
  String get decision => 'Décision';

  @override
  String get add => 'Ajouter';

  @override
  String get cancel => 'Annuler';

  @override
  String get close => 'Fermer';

  @override
  String get clear => 'Effacer';

  @override
  String get on => 'ON';

  @override
  String get off => 'OFF';

  @override
  String get bg_color_title => 'Couleur d’arrière-plan';

  @override
  String get language_title => 'Langue';

  @override
  String get bio_auth_title => 'Authentification biométrique';

  @override
  String get complete_date => 'Date de finalisation';

  @override
  String get uncompleted => 'Incomplet';

  @override
  String get selectLanguage_message => 'Veuillez sélectionner une langue.';

  @override
  String get notification_setting => 'Paramètres de notification';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return 'Activer les notifications pour les moments d’évaluation et les échéances de décision : $onOrOff.\nEst-ce que cela vous convient ?';
  }

  @override
  String get input_required_error => 'Veuillez saisir une valeur.';

  @override
  String step_title(Object num) {
    return 'Étape $num';
  }

  @override
  String get add_item_description1 =>
      'Quelle décision essayez-vous de prendre ?\nVeuillez saisir vos options.';

  @override
  String get add_item_description2 =>
      'Qu’est-ce qui influence cette décision ?\nVeuillez saisir vos raisons.';

  @override
  String get add_item_description3 =>
      'Prenez le temps d’organiser vos pensées.\nVeuillez définir une date de décision et une fréquence de révision.';

  @override
  String get item_title => 'ex. : Changer de travail ou non';

  @override
  String get item_decision_a_title => 'ex. : Changer de travail';

  @override
  String get item_decision_b_title => 'ex. : Rester dans son emploi actuel';

  @override
  String get item_reasons_validation_message =>
      'Veuillez saisir entre 3 et 5 raisons.';

  @override
  String get add_item_deadline_title => 'Date de décision';

  @override
  String get add_item_evaluation_frequency_title => 'Fréquence de révision';

  @override
  String get add_item_evaluation_frequency_suffix => 'fois / jour';

  @override
  String evaluation_frequency_error(Object day) {
    return 'Veuillez définir une valeur dans les $day jours.';
  }

  @override
  String next_evaluation_date(Object date) {
    return 'Prochaine révision : $date';
  }

  @override
  String deadline_date(Object date) {
    return 'Date de décision : $date';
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
    return 'Résultat de la décision : $_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return 'Une fréquence permettant de réfléchir environ 5 fois avant la date de décision est recommandée.\nÀ titre indicatif, cela correspondrait à une révision tous les $day jours.';
  }

  @override
  String get consider_item_num_over_error =>
      'Pour garder les choses faciles à gérer, veuillez limiter vos éléments à 100 en supprimant les plus anciens si nécessaire.';

  @override
  String get delete_consider_item_confirm =>
      'Supprimer cet élément ?\nÊtes-vous sûr ?';

  @override
  String get view_consider_item_evaluation_rate_title => 'Tendance actuelle';

  @override
  String get view_consider_reason_title => 'Raisons et sentiments actuels';

  @override
  String get evaluation_texts =>
      'Tendance vers A/Légèrement vers A/Neutre/Légèrement vers B/Tendance vers B';

  @override
  String get evaluation_transition => 'Évolution des sentiments (%)';

  @override
  String get evaluation_title => 'Vers quoi penchez-vous aujourd’hui ?';

  @override
  String get aOrbTitle => 'Après y avoir bien réfléchi, que choisirez-vous ?';

  @override
  String get aOrbSubTitle => 'Quel que soit votre choix, c’est votre décision.';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two:
          'Même le temps passé à hésiter faisait partie de la décision.\nQue votre choix vous apporte du bonheur.',
      one:
          'C’est la réponse à laquelle vous êtes arrivé après mûre réflexion.\nC’est certainement un choix important pour vous.',
      zero: 'Que cette décision vous mène vers des moments précieux.',
    );
    return 'Bon travail.\n$_temp0';
  }

  @override
  String get notification_evaluation_message =>
      'Il est temps pour votre réflexion programmée.\nSouhaitez-vous enregistrer votre ressenti actuel ?';

  @override
  String get notification_deadline_message =>
      'Votre date de décision prévue est arrivée.';

  @override
  String get title_pin_lock => 'Paramètres de verrouillage';

  @override
  String get pin_input_title => 'Saisir le code de déverrouillage';

  @override
  String get forgot_pin_title => 'Code de déverrouillage oublié ?';

  @override
  String get pin_length => 'Longueur du code';

  @override
  String get pin_verify_title =>
      'Veuillez saisir votre code de déverrouillage.';

  @override
  String get pin_register_title =>
      'Saisissez un nouveau code de déverrouillage à enregistrer.';

  @override
  String get pin_confirm_title =>
      'Pour confirmation, veuillez saisir à nouveau le même code.';

  @override
  String get pin_require_message =>
      'Aucun code de déverrouillage n’a encore été enregistré.\nSouhaitez-vous en définir un ?';

  @override
  String get pin_confirm_error =>
      'Les codes ne correspondent pas. Veuillez recommencer.';

  @override
  String get pin_verify_error => 'Le code est incorrect.';

  @override
  String get pin_delete_confirm =>
      'Le code de déverrouillage sera supprimé.\nCependant, toutes les décisions enregistrées jusqu’à présent seront également supprimées.\nÊtes-vous sûr ?';

  @override
  String get pin_delete_complete =>
      'Le code de déverrouillage a été supprimé.\nVeuillez enregistrer un nouveau code.';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/fr/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/fr/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/fr/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_fr.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_fr.md';
}

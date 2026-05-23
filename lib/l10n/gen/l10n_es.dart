// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class L10nEs extends L10n {
  L10nEs([String locale = 'es']) : super(locale);

  @override
  String get supportedLanguages =>
      'Inglés,Japonés,Chino simplificado,Chino tradicional,Coreano,Alemán,Francés,Español,Árabe,Hindi,Portugués';

  @override
  String get ok => 'OK';

  @override
  String get create => 'Crear';

  @override
  String get save => 'Guardar';

  @override
  String get next => 'Siguiente';

  @override
  String get register => 'Registrar';

  @override
  String get decision => 'Decisión';

  @override
  String get add => 'Agregar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get close => 'Cerrar';

  @override
  String get clear => 'Borrar';

  @override
  String get on => 'ON';

  @override
  String get off => 'OFF';

  @override
  String get bg_color_title => 'Color de fondo';

  @override
  String get language_title => 'Idioma';

  @override
  String get bio_auth_title => 'Autenticación biométrica';

  @override
  String get complete_date => 'Fecha de finalización';

  @override
  String get uncompleted => 'Incompleto';

  @override
  String get selectLanguage_message => 'Por favor, selecciona un idioma.';

  @override
  String get notification_setting => 'Configuración de notificaciones';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return 'Activar las notificaciones para los momentos de evaluación y las fechas límite de decisión: $onOrOff.\n¿Está bien así?';
  }

  @override
  String get input_required_error => 'Por favor, introduce un valor.';

  @override
  String step_title(Object num) {
    return 'Paso $num';
  }

  @override
  String get add_item_description1 =>
      '¿Qué estás intentando decidir?\nPor favor, introduce tus opciones.';

  @override
  String get add_item_description2 =>
      '¿Qué está influyendo en esta decisión?\nPor favor, introduce tus razones.';

  @override
  String get add_item_description3 =>
      'Tómate tu tiempo para organizar tus pensamientos.\nPor favor, establece una fecha de decisión y una frecuencia de revisión.';

  @override
  String get item_title => 'p. ej. Cambiar de trabajo o no';

  @override
  String get item_decision_a_title => 'p. ej. Cambiar de trabajo';

  @override
  String get item_decision_b_title => 'p. ej. Permanecer en el trabajo actual';

  @override
  String get item_reasons_validation_message =>
      'Por favor, introduce entre 3 y 5 razones.';

  @override
  String get add_item_deadline_title => 'Fecha de decisión';

  @override
  String get add_item_evaluation_frequency_title => 'Frecuencia de revisión';

  @override
  String get add_item_evaluation_frequency_suffix => 'veces / día';

  @override
  String evaluation_frequency_error(Object day) {
    return 'Por favor, configúralo dentro de $day días.';
  }

  @override
  String next_evaluation_date(Object date) {
    return 'Próxima revisión: $date';
  }

  @override
  String deadline_date(Object date) {
    return 'Fecha de decisión: $date';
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
    return 'Resultado de la decisión: $_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return 'Se recomienda una frecuencia que te permita reflexionar unas 5 veces antes de la fecha de decisión.\nComo referencia, sería una revisión cada $day días.';
  }

  @override
  String get consider_item_num_over_error =>
      'Para mantener todo manejable, organiza tus elementos dentro de un máximo de 100 eliminando los más antiguos si es necesario.';

  @override
  String get delete_consider_item_confirm =>
      '¿Eliminar este elemento?\n¿Estás seguro?';

  @override
  String get view_consider_item_evaluation_rate_title => 'Tendencia actual';

  @override
  String get view_consider_reason_title => 'Razones y sentimientos actuales';

  @override
  String get evaluation_texts =>
      'Tendencia hacia A/Ligeramente hacia A/Neutral/Ligeramente hacia B/Tendencia hacia B';

  @override
  String get evaluation_transition => 'Cambios en los sentimientos (%)';

  @override
  String get evaluation_title => '¿Hacia qué opción te inclinas hoy?';

  @override
  String get aOrbTitle => 'Después de pensarlo bien, ¿qué elegirás?';

  @override
  String get aOrbSubTitle => 'Elijas lo que elijas, es tu decisión.';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two:
          'Incluso el tiempo que pasaste dudando fue parte de la decisión.\nQue tu elección te traiga felicidad.',
      one:
          'Esta es la respuesta a la que llegaste tras pensarlo cuidadosamente.\nSin duda, es una elección importante para ti.',
      zero: 'Que esta decisión te lleve a momentos significativos.',
    );
    return 'Buen trabajo.\n$_temp0';
  }

  @override
  String get notification_evaluation_message =>
      'Ha llegado el momento de tu reflexión programada.\n¿Te gustaría registrar cómo te sientes ahora mismo?';

  @override
  String get notification_deadline_message =>
      'Ha llegado la fecha de decisión programada.';

  @override
  String get title_pin_lock => 'Configuración de bloqueo';

  @override
  String get pin_input_title => 'Introducir código de desbloqueo';

  @override
  String get forgot_pin_title => '¿Olvidaste el código de desbloqueo?';

  @override
  String get pin_length => 'Longitud del código';

  @override
  String get pin_verify_title =>
      'Por favor, introduzca el código de desbloqueo.';

  @override
  String get pin_register_title =>
      'Introduzca un nuevo código de desbloqueo para registrarlo.';

  @override
  String get pin_confirm_title =>
      'Para confirmar, introduzca el mismo código nuevamente.';

  @override
  String get pin_require_message =>
      'Aún no se ha registrado un código de desbloqueo.\n¿Desea configurarlo?';

  @override
  String get pin_confirm_error =>
      'Los códigos no coinciden. Por favor, inténtelo de nuevo.';

  @override
  String get pin_verify_error => 'El código es incorrecto.';

  @override
  String get pin_delete_confirm =>
      'El código de desbloqueo será eliminado.\nSin embargo, todos los datos introducidos hoy también se eliminarán.\n¿Está seguro?';

  @override
  String get pin_delete_complete =>
      'El código de desbloqueo ha sido eliminado.\nPor favor, registre un nuevo código.';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/es/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/es/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/es/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_es.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_es.md';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class L10nPt extends L10n {
  L10nPt([String locale = 'pt']) : super(locale);

  @override
  String get supportedLanguages =>
      'Inglês,Japonês,Chinês Simplificado,Chinês Tradicional,Coreano,Alemão,Francês,Espanhol,Árabe,Hindi,Português';

  @override
  String get ok => 'OK';

  @override
  String get create => 'Criar';

  @override
  String get save => 'Salvar';

  @override
  String get next => 'Próximo';

  @override
  String get register => 'Registrar';

  @override
  String get decision => 'Decisão';

  @override
  String get add => 'Adicionar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get close => 'Fechar';

  @override
  String get clear => 'Limpar';

  @override
  String get on => 'Ligado';

  @override
  String get off => 'Desligado';

  @override
  String get bg_color_title => 'Cor de Fundo';

  @override
  String get language_title => 'Idioma';

  @override
  String get bio_auth_title => 'Autenticação Biométrica';

  @override
  String get complete_date => 'Data de Conclusão';

  @override
  String get uncompleted => 'Incompleto';

  @override
  String get selectLanguage_message => 'Selecione um idioma.';

  @override
  String get notification_setting => 'Configurações de Notificação';

  @override
  String notification_setting_confirm(Object onOrOff) {
    return 'Deseja $onOrOff as notificações para os momentos de avaliação e prazos de decisão?\nTudo bem assim?';
  }

  @override
  String get input_required_error => 'Por favor, insira um valor.';

  @override
  String step_title(Object num) {
    return 'Etapa $num';
  }

  @override
  String get add_item_description1 =>
      'Sobre o que você está tentando decidir?\nInsira suas opções.';

  @override
  String get add_item_description2 =>
      'O que está influenciando esta decisão?\nInsira seus motivos.';

  @override
  String get add_item_description3 =>
      'Reserve um tempo para organizar seus pensamentos.\nDefina uma data de decisão e a frequência de revisão.';

  @override
  String get item_title => 'ex.: Mudar de emprego ou não';

  @override
  String get item_decision_a_title => 'ex.: Mudar de emprego';

  @override
  String get item_decision_b_title => 'ex.: Permanecer no emprego atual';

  @override
  String get item_reasons_validation_message => 'Insira de 3 a 5 motivos.';

  @override
  String get add_item_deadline_title => 'Data da Decisão';

  @override
  String get add_item_evaluation_frequency_title => 'Frequência de Revisão';

  @override
  String get add_item_evaluation_frequency_suffix => 'vezes / dia';

  @override
  String evaluation_frequency_error(Object day) {
    return 'Defina dentro de $day dias.';
  }

  @override
  String next_evaluation_date(Object date) {
    return 'Próxima Revisão: $date';
  }

  @override
  String deadline_date(Object date) {
    return 'Data da Decisão: $date';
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
    return 'Resultado da Decisão: $_temp0';
  }

  @override
  String recommend_evaluation_frequency(Object day) {
    return 'Recomenda-se uma frequência que permita refletir cerca de 5 vezes antes da data da decisão.\nComo referência, isso seria uma revisão a cada $day dias.';
  }

  @override
  String get consider_item_num_over_error =>
      'Para manter tudo organizado, limite seus itens a 100 removendo os mais antigos, se necessário.';

  @override
  String get delete_consider_item_confirm => 'Excluir este item?\nTem certeza?';

  @override
  String get view_consider_item_evaluation_rate_title => 'Tendência Atual';

  @override
  String get view_consider_reason_title => 'Motivos e Sentimentos Atuais';

  @override
  String get evaluation_texts =>
      'Tendendo para A/Levemente para A/Neutro/Levemente para B/Tendendo para B';

  @override
  String get evaluation_transition => 'Mudanças de Sentimento (%)';

  @override
  String get evaluation_title => 'Para qual lado você está tendendo hoje?';

  @override
  String get aOrbTitle => 'Depois de pensar bem, o que você vai escolher?';

  @override
  String get aOrbSubTitle =>
      'Qualquer que seja sua escolha, ela é sua decisão.';

  @override
  String get aOrbSelection => 'A/B';

  @override
  String decision_message(num index) {
    String _temp0 = intl.Intl.pluralLogic(
      index,
      locale: localeName,
      other: '',
      two:
          'Até o tempo que você passou hesitando fez parte da decisão.\nQue sua escolha lhe traga felicidade.',
      one:
          'Esta é a resposta que você encontrou após muita reflexão.\nCertamente é uma escolha importante para você.',
      zero: 'Que esta decisão leve você a momentos significativos.',
    );
    return 'Bom trabalho.\n$_temp0';
  }

  @override
  String get notification_evaluation_message =>
      'Chegou o momento da sua reflexão programada.\nGostaria de registrar como está se sentindo agora?';

  @override
  String get notification_deadline_message =>
      'A data de decisão programada chegou.';

  @override
  String get title_pin_lock => 'Configurações de bloqueio';

  @override
  String get pin_input_title => 'Inserir código de desbloqueio';

  @override
  String get forgot_pin_title => 'Esqueceu o código de desbloqueio?';

  @override
  String get pin_length => 'Comprimento do código';

  @override
  String get pin_verify_title => 'Por favor, insira o código de desbloqueio.';

  @override
  String get pin_register_title =>
      'Insira um novo código de desbloqueio para registrar.';

  @override
  String get pin_confirm_title =>
      'Para confirmação, insira o mesmo código novamente.';

  @override
  String get pin_require_message =>
      'Nenhum código de desbloqueio foi registrado ainda.\nDeseja configurá-lo?';

  @override
  String get pin_confirm_error =>
      'Os códigos não coincidem. Por favor, tente novamente.';

  @override
  String get pin_verify_error => 'Código incorreto.';

  @override
  String get pin_delete_confirm =>
      'O código de desbloqueio será excluído.\nNo entanto, todas as decisões registradas até agora também serão excluídas.\nTem certeza?';

  @override
  String get pin_delete_complete =>
      'O código de desbloqueio foi excluído.\nPor favor, registre um novo código.';

  @override
  String get top_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/top/pt/';

  @override
  String get item_hint_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/item/pt/';

  @override
  String get about_url =>
      'https://chacha0appdev.github.io/DecisionScale/hint/about/pt/about.md';

  @override
  String get ua_url =>
      'https://chacha0appdev.github.io/DecisionScale/ua/userAgreement_pt.md';

  @override
  String get pp_url =>
      'https://chacha0appdev.github.io/DecisionScale/pp/privacyPolicy_pt.md';
}

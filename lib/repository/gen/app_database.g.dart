// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../app_database.dart';

// ignore_for_file: type=lint
class $ConsiderItemsTable extends ConsiderItems
    with TableInfo<$ConsiderItemsTable, ConsiderItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConsiderItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sortNoMeta = const VerificationMeta('sortNo');
  @override
  late final GeneratedColumn<int> sortNo = GeneratedColumn<int>(
    'sort_no',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _decisionAMeta = const VerificationMeta(
    'decisionA',
  );
  @override
  late final GeneratedColumn<String> decisionA = GeneratedColumn<String>(
    'decision_a',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _decisionBMeta = const VerificationMeta(
    'decisionB',
  );
  @override
  late final GeneratedColumn<String> decisionB = GeneratedColumn<String>(
    'decision_b',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aOrBMeta = const VerificationMeta('aOrB');
  @override
  late final GeneratedColumn<int> aOrB = GeneratedColumn<int>(
    'a_or_b',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: Constant(0),
  );
  static const VerificationMeta _startDtMeta = const VerificationMeta(
    'startDt',
  );
  @override
  late final GeneratedColumn<DateTime> startDt = GeneratedColumn<DateTime>(
    'start_dt',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deadlineDtMeta = const VerificationMeta(
    'deadlineDt',
  );
  @override
  late final GeneratedColumn<DateTime> deadlineDt = GeneratedColumn<DateTime>(
    'deadline_dt',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _evaluationFrequencyMeta =
      const VerificationMeta('evaluationFrequency');
  @override
  late final GeneratedColumn<int> evaluationFrequency = GeneratedColumn<int>(
    'evaluation_frequency',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sortNo,
    title,
    decisionA,
    decisionB,
    aOrB,
    startDt,
    deadlineDt,
    evaluationFrequency,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'consider_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConsiderItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sort_no')) {
      context.handle(
        _sortNoMeta,
        sortNo.isAcceptableOrUnknown(data['sort_no']!, _sortNoMeta),
      );
    } else if (isInserting) {
      context.missing(_sortNoMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('decision_a')) {
      context.handle(
        _decisionAMeta,
        decisionA.isAcceptableOrUnknown(data['decision_a']!, _decisionAMeta),
      );
    } else if (isInserting) {
      context.missing(_decisionAMeta);
    }
    if (data.containsKey('decision_b')) {
      context.handle(
        _decisionBMeta,
        decisionB.isAcceptableOrUnknown(data['decision_b']!, _decisionBMeta),
      );
    } else if (isInserting) {
      context.missing(_decisionBMeta);
    }
    if (data.containsKey('a_or_b')) {
      context.handle(
        _aOrBMeta,
        aOrB.isAcceptableOrUnknown(data['a_or_b']!, _aOrBMeta),
      );
    }
    if (data.containsKey('start_dt')) {
      context.handle(
        _startDtMeta,
        startDt.isAcceptableOrUnknown(data['start_dt']!, _startDtMeta),
      );
    } else if (isInserting) {
      context.missing(_startDtMeta);
    }
    if (data.containsKey('deadline_dt')) {
      context.handle(
        _deadlineDtMeta,
        deadlineDt.isAcceptableOrUnknown(data['deadline_dt']!, _deadlineDtMeta),
      );
    } else if (isInserting) {
      context.missing(_deadlineDtMeta);
    }
    if (data.containsKey('evaluation_frequency')) {
      context.handle(
        _evaluationFrequencyMeta,
        evaluationFrequency.isAcceptableOrUnknown(
          data['evaluation_frequency']!,
          _evaluationFrequencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_evaluationFrequencyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConsiderItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConsiderItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sortNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_no'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      decisionA: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}decision_a'],
      )!,
      decisionB: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}decision_b'],
      )!,
      aOrB: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}a_or_b'],
      )!,
      startDt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_dt'],
      )!,
      deadlineDt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deadline_dt'],
      )!,
      evaluationFrequency: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}evaluation_frequency'],
      )!,
    );
  }

  @override
  $ConsiderItemsTable createAlias(String alias) {
    return $ConsiderItemsTable(attachedDatabase, alias);
  }
}

class ConsiderItem extends DataClass implements Insertable<ConsiderItem> {
  final int id;
  final int sortNo;
  final String title;
  final String decisionA;
  final String decisionB;
  final int aOrB;
  final DateTime startDt;
  final DateTime deadlineDt;
  final int evaluationFrequency;
  const ConsiderItem({
    required this.id,
    required this.sortNo,
    required this.title,
    required this.decisionA,
    required this.decisionB,
    required this.aOrB,
    required this.startDt,
    required this.deadlineDt,
    required this.evaluationFrequency,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sort_no'] = Variable<int>(sortNo);
    map['title'] = Variable<String>(title);
    map['decision_a'] = Variable<String>(decisionA);
    map['decision_b'] = Variable<String>(decisionB);
    map['a_or_b'] = Variable<int>(aOrB);
    map['start_dt'] = Variable<DateTime>(startDt);
    map['deadline_dt'] = Variable<DateTime>(deadlineDt);
    map['evaluation_frequency'] = Variable<int>(evaluationFrequency);
    return map;
  }

  ConsiderItemsCompanion toCompanion(bool nullToAbsent) {
    return ConsiderItemsCompanion(
      id: Value(id),
      sortNo: Value(sortNo),
      title: Value(title),
      decisionA: Value(decisionA),
      decisionB: Value(decisionB),
      aOrB: Value(aOrB),
      startDt: Value(startDt),
      deadlineDt: Value(deadlineDt),
      evaluationFrequency: Value(evaluationFrequency),
    );
  }

  factory ConsiderItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConsiderItem(
      id: serializer.fromJson<int>(json['id']),
      sortNo: serializer.fromJson<int>(json['sortNo']),
      title: serializer.fromJson<String>(json['title']),
      decisionA: serializer.fromJson<String>(json['decisionA']),
      decisionB: serializer.fromJson<String>(json['decisionB']),
      aOrB: serializer.fromJson<int>(json['aOrB']),
      startDt: serializer.fromJson<DateTime>(json['startDt']),
      deadlineDt: serializer.fromJson<DateTime>(json['deadlineDt']),
      evaluationFrequency: serializer.fromJson<int>(
        json['evaluationFrequency'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sortNo': serializer.toJson<int>(sortNo),
      'title': serializer.toJson<String>(title),
      'decisionA': serializer.toJson<String>(decisionA),
      'decisionB': serializer.toJson<String>(decisionB),
      'aOrB': serializer.toJson<int>(aOrB),
      'startDt': serializer.toJson<DateTime>(startDt),
      'deadlineDt': serializer.toJson<DateTime>(deadlineDt),
      'evaluationFrequency': serializer.toJson<int>(evaluationFrequency),
    };
  }

  ConsiderItem copyWith({
    int? id,
    int? sortNo,
    String? title,
    String? decisionA,
    String? decisionB,
    int? aOrB,
    DateTime? startDt,
    DateTime? deadlineDt,
    int? evaluationFrequency,
  }) => ConsiderItem(
    id: id ?? this.id,
    sortNo: sortNo ?? this.sortNo,
    title: title ?? this.title,
    decisionA: decisionA ?? this.decisionA,
    decisionB: decisionB ?? this.decisionB,
    aOrB: aOrB ?? this.aOrB,
    startDt: startDt ?? this.startDt,
    deadlineDt: deadlineDt ?? this.deadlineDt,
    evaluationFrequency: evaluationFrequency ?? this.evaluationFrequency,
  );
  ConsiderItem copyWithCompanion(ConsiderItemsCompanion data) {
    return ConsiderItem(
      id: data.id.present ? data.id.value : this.id,
      sortNo: data.sortNo.present ? data.sortNo.value : this.sortNo,
      title: data.title.present ? data.title.value : this.title,
      decisionA: data.decisionA.present ? data.decisionA.value : this.decisionA,
      decisionB: data.decisionB.present ? data.decisionB.value : this.decisionB,
      aOrB: data.aOrB.present ? data.aOrB.value : this.aOrB,
      startDt: data.startDt.present ? data.startDt.value : this.startDt,
      deadlineDt: data.deadlineDt.present
          ? data.deadlineDt.value
          : this.deadlineDt,
      evaluationFrequency: data.evaluationFrequency.present
          ? data.evaluationFrequency.value
          : this.evaluationFrequency,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConsiderItem(')
          ..write('id: $id, ')
          ..write('sortNo: $sortNo, ')
          ..write('title: $title, ')
          ..write('decisionA: $decisionA, ')
          ..write('decisionB: $decisionB, ')
          ..write('aOrB: $aOrB, ')
          ..write('startDt: $startDt, ')
          ..write('deadlineDt: $deadlineDt, ')
          ..write('evaluationFrequency: $evaluationFrequency')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sortNo,
    title,
    decisionA,
    decisionB,
    aOrB,
    startDt,
    deadlineDt,
    evaluationFrequency,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConsiderItem &&
          other.id == this.id &&
          other.sortNo == this.sortNo &&
          other.title == this.title &&
          other.decisionA == this.decisionA &&
          other.decisionB == this.decisionB &&
          other.aOrB == this.aOrB &&
          other.startDt == this.startDt &&
          other.deadlineDt == this.deadlineDt &&
          other.evaluationFrequency == this.evaluationFrequency);
}

class ConsiderItemsCompanion extends UpdateCompanion<ConsiderItem> {
  final Value<int> id;
  final Value<int> sortNo;
  final Value<String> title;
  final Value<String> decisionA;
  final Value<String> decisionB;
  final Value<int> aOrB;
  final Value<DateTime> startDt;
  final Value<DateTime> deadlineDt;
  final Value<int> evaluationFrequency;
  const ConsiderItemsCompanion({
    this.id = const Value.absent(),
    this.sortNo = const Value.absent(),
    this.title = const Value.absent(),
    this.decisionA = const Value.absent(),
    this.decisionB = const Value.absent(),
    this.aOrB = const Value.absent(),
    this.startDt = const Value.absent(),
    this.deadlineDt = const Value.absent(),
    this.evaluationFrequency = const Value.absent(),
  });
  ConsiderItemsCompanion.insert({
    this.id = const Value.absent(),
    required int sortNo,
    required String title,
    required String decisionA,
    required String decisionB,
    this.aOrB = const Value.absent(),
    required DateTime startDt,
    required DateTime deadlineDt,
    required int evaluationFrequency,
  }) : sortNo = Value(sortNo),
       title = Value(title),
       decisionA = Value(decisionA),
       decisionB = Value(decisionB),
       startDt = Value(startDt),
       deadlineDt = Value(deadlineDt),
       evaluationFrequency = Value(evaluationFrequency);
  static Insertable<ConsiderItem> custom({
    Expression<int>? id,
    Expression<int>? sortNo,
    Expression<String>? title,
    Expression<String>? decisionA,
    Expression<String>? decisionB,
    Expression<int>? aOrB,
    Expression<DateTime>? startDt,
    Expression<DateTime>? deadlineDt,
    Expression<int>? evaluationFrequency,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sortNo != null) 'sort_no': sortNo,
      if (title != null) 'title': title,
      if (decisionA != null) 'decision_a': decisionA,
      if (decisionB != null) 'decision_b': decisionB,
      if (aOrB != null) 'a_or_b': aOrB,
      if (startDt != null) 'start_dt': startDt,
      if (deadlineDt != null) 'deadline_dt': deadlineDt,
      if (evaluationFrequency != null)
        'evaluation_frequency': evaluationFrequency,
    });
  }

  ConsiderItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? sortNo,
    Value<String>? title,
    Value<String>? decisionA,
    Value<String>? decisionB,
    Value<int>? aOrB,
    Value<DateTime>? startDt,
    Value<DateTime>? deadlineDt,
    Value<int>? evaluationFrequency,
  }) {
    return ConsiderItemsCompanion(
      id: id ?? this.id,
      sortNo: sortNo ?? this.sortNo,
      title: title ?? this.title,
      decisionA: decisionA ?? this.decisionA,
      decisionB: decisionB ?? this.decisionB,
      aOrB: aOrB ?? this.aOrB,
      startDt: startDt ?? this.startDt,
      deadlineDt: deadlineDt ?? this.deadlineDt,
      evaluationFrequency: evaluationFrequency ?? this.evaluationFrequency,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sortNo.present) {
      map['sort_no'] = Variable<int>(sortNo.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (decisionA.present) {
      map['decision_a'] = Variable<String>(decisionA.value);
    }
    if (decisionB.present) {
      map['decision_b'] = Variable<String>(decisionB.value);
    }
    if (aOrB.present) {
      map['a_or_b'] = Variable<int>(aOrB.value);
    }
    if (startDt.present) {
      map['start_dt'] = Variable<DateTime>(startDt.value);
    }
    if (deadlineDt.present) {
      map['deadline_dt'] = Variable<DateTime>(deadlineDt.value);
    }
    if (evaluationFrequency.present) {
      map['evaluation_frequency'] = Variable<int>(evaluationFrequency.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConsiderItemsCompanion(')
          ..write('id: $id, ')
          ..write('sortNo: $sortNo, ')
          ..write('title: $title, ')
          ..write('decisionA: $decisionA, ')
          ..write('decisionB: $decisionB, ')
          ..write('aOrB: $aOrB, ')
          ..write('startDt: $startDt, ')
          ..write('deadlineDt: $deadlineDt, ')
          ..write('evaluationFrequency: $evaluationFrequency')
          ..write(')'))
        .toString();
  }
}

class $ConsiderReasonsTable extends ConsiderReasons
    with TableInfo<$ConsiderReasonsTable, ConsiderReason> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConsiderReasonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _considerItemIdMeta = const VerificationMeta(
    'considerItemId',
  );
  @override
  late final GeneratedColumn<int> considerItemId = GeneratedColumn<int>(
    'consider_item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _registerDtMeta = const VerificationMeta(
    'registerDt',
  );
  @override
  late final GeneratedColumn<DateTime> registerDt = GeneratedColumn<DateTime>(
    'register_dt',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortNoMeta = const VerificationMeta('sortNo');
  @override
  late final GeneratedColumn<int> sortNo = GeneratedColumn<int>(
    'sort_no',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _evaluationMeta = const VerificationMeta(
    'evaluation',
  );
  @override
  late final GeneratedColumn<int> evaluation = GeneratedColumn<int>(
    'evaluation',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    considerItemId,
    registerDt,
    sortNo,
    title,
    evaluation,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'consider_reasons';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConsiderReason> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('consider_item_id')) {
      context.handle(
        _considerItemIdMeta,
        considerItemId.isAcceptableOrUnknown(
          data['consider_item_id']!,
          _considerItemIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_considerItemIdMeta);
    }
    if (data.containsKey('register_dt')) {
      context.handle(
        _registerDtMeta,
        registerDt.isAcceptableOrUnknown(data['register_dt']!, _registerDtMeta),
      );
    } else if (isInserting) {
      context.missing(_registerDtMeta);
    }
    if (data.containsKey('sort_no')) {
      context.handle(
        _sortNoMeta,
        sortNo.isAcceptableOrUnknown(data['sort_no']!, _sortNoMeta),
      );
    } else if (isInserting) {
      context.missing(_sortNoMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('evaluation')) {
      context.handle(
        _evaluationMeta,
        evaluation.isAcceptableOrUnknown(data['evaluation']!, _evaluationMeta),
      );
    } else if (isInserting) {
      context.missing(_evaluationMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConsiderReason map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConsiderReason(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      considerItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}consider_item_id'],
      )!,
      registerDt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}register_dt'],
      )!,
      sortNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_no'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      evaluation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}evaluation'],
      )!,
    );
  }

  @override
  $ConsiderReasonsTable createAlias(String alias) {
    return $ConsiderReasonsTable(attachedDatabase, alias);
  }
}

class ConsiderReason extends DataClass implements Insertable<ConsiderReason> {
  final int id;
  final int considerItemId;
  final DateTime registerDt;
  final int sortNo;
  final String title;
  final int evaluation;
  const ConsiderReason({
    required this.id,
    required this.considerItemId,
    required this.registerDt,
    required this.sortNo,
    required this.title,
    required this.evaluation,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['consider_item_id'] = Variable<int>(considerItemId);
    map['register_dt'] = Variable<DateTime>(registerDt);
    map['sort_no'] = Variable<int>(sortNo);
    map['title'] = Variable<String>(title);
    map['evaluation'] = Variable<int>(evaluation);
    return map;
  }

  ConsiderReasonsCompanion toCompanion(bool nullToAbsent) {
    return ConsiderReasonsCompanion(
      id: Value(id),
      considerItemId: Value(considerItemId),
      registerDt: Value(registerDt),
      sortNo: Value(sortNo),
      title: Value(title),
      evaluation: Value(evaluation),
    );
  }

  factory ConsiderReason.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConsiderReason(
      id: serializer.fromJson<int>(json['id']),
      considerItemId: serializer.fromJson<int>(json['considerItemId']),
      registerDt: serializer.fromJson<DateTime>(json['registerDt']),
      sortNo: serializer.fromJson<int>(json['sortNo']),
      title: serializer.fromJson<String>(json['title']),
      evaluation: serializer.fromJson<int>(json['evaluation']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'considerItemId': serializer.toJson<int>(considerItemId),
      'registerDt': serializer.toJson<DateTime>(registerDt),
      'sortNo': serializer.toJson<int>(sortNo),
      'title': serializer.toJson<String>(title),
      'evaluation': serializer.toJson<int>(evaluation),
    };
  }

  ConsiderReason copyWith({
    int? id,
    int? considerItemId,
    DateTime? registerDt,
    int? sortNo,
    String? title,
    int? evaluation,
  }) => ConsiderReason(
    id: id ?? this.id,
    considerItemId: considerItemId ?? this.considerItemId,
    registerDt: registerDt ?? this.registerDt,
    sortNo: sortNo ?? this.sortNo,
    title: title ?? this.title,
    evaluation: evaluation ?? this.evaluation,
  );
  ConsiderReason copyWithCompanion(ConsiderReasonsCompanion data) {
    return ConsiderReason(
      id: data.id.present ? data.id.value : this.id,
      considerItemId: data.considerItemId.present
          ? data.considerItemId.value
          : this.considerItemId,
      registerDt: data.registerDt.present
          ? data.registerDt.value
          : this.registerDt,
      sortNo: data.sortNo.present ? data.sortNo.value : this.sortNo,
      title: data.title.present ? data.title.value : this.title,
      evaluation: data.evaluation.present
          ? data.evaluation.value
          : this.evaluation,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConsiderReason(')
          ..write('id: $id, ')
          ..write('considerItemId: $considerItemId, ')
          ..write('registerDt: $registerDt, ')
          ..write('sortNo: $sortNo, ')
          ..write('title: $title, ')
          ..write('evaluation: $evaluation')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, considerItemId, registerDt, sortNo, title, evaluation);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConsiderReason &&
          other.id == this.id &&
          other.considerItemId == this.considerItemId &&
          other.registerDt == this.registerDt &&
          other.sortNo == this.sortNo &&
          other.title == this.title &&
          other.evaluation == this.evaluation);
}

class ConsiderReasonsCompanion extends UpdateCompanion<ConsiderReason> {
  final Value<int> id;
  final Value<int> considerItemId;
  final Value<DateTime> registerDt;
  final Value<int> sortNo;
  final Value<String> title;
  final Value<int> evaluation;
  const ConsiderReasonsCompanion({
    this.id = const Value.absent(),
    this.considerItemId = const Value.absent(),
    this.registerDt = const Value.absent(),
    this.sortNo = const Value.absent(),
    this.title = const Value.absent(),
    this.evaluation = const Value.absent(),
  });
  ConsiderReasonsCompanion.insert({
    this.id = const Value.absent(),
    required int considerItemId,
    required DateTime registerDt,
    required int sortNo,
    required String title,
    required int evaluation,
  }) : considerItemId = Value(considerItemId),
       registerDt = Value(registerDt),
       sortNo = Value(sortNo),
       title = Value(title),
       evaluation = Value(evaluation);
  static Insertable<ConsiderReason> custom({
    Expression<int>? id,
    Expression<int>? considerItemId,
    Expression<DateTime>? registerDt,
    Expression<int>? sortNo,
    Expression<String>? title,
    Expression<int>? evaluation,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (considerItemId != null) 'consider_item_id': considerItemId,
      if (registerDt != null) 'register_dt': registerDt,
      if (sortNo != null) 'sort_no': sortNo,
      if (title != null) 'title': title,
      if (evaluation != null) 'evaluation': evaluation,
    });
  }

  ConsiderReasonsCompanion copyWith({
    Value<int>? id,
    Value<int>? considerItemId,
    Value<DateTime>? registerDt,
    Value<int>? sortNo,
    Value<String>? title,
    Value<int>? evaluation,
  }) {
    return ConsiderReasonsCompanion(
      id: id ?? this.id,
      considerItemId: considerItemId ?? this.considerItemId,
      registerDt: registerDt ?? this.registerDt,
      sortNo: sortNo ?? this.sortNo,
      title: title ?? this.title,
      evaluation: evaluation ?? this.evaluation,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (considerItemId.present) {
      map['consider_item_id'] = Variable<int>(considerItemId.value);
    }
    if (registerDt.present) {
      map['register_dt'] = Variable<DateTime>(registerDt.value);
    }
    if (sortNo.present) {
      map['sort_no'] = Variable<int>(sortNo.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (evaluation.present) {
      map['evaluation'] = Variable<int>(evaluation.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConsiderReasonsCompanion(')
          ..write('id: $id, ')
          ..write('considerItemId: $considerItemId, ')
          ..write('registerDt: $registerDt, ')
          ..write('sortNo: $sortNo, ')
          ..write('title: $title, ')
          ..write('evaluation: $evaluation')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ConsiderItemsTable considerItems = $ConsiderItemsTable(this);
  late final $ConsiderReasonsTable considerReasons = $ConsiderReasonsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    considerItems,
    considerReasons,
  ];
}

typedef $$ConsiderItemsTableCreateCompanionBuilder =
    ConsiderItemsCompanion Function({
      Value<int> id,
      required int sortNo,
      required String title,
      required String decisionA,
      required String decisionB,
      Value<int> aOrB,
      required DateTime startDt,
      required DateTime deadlineDt,
      required int evaluationFrequency,
    });
typedef $$ConsiderItemsTableUpdateCompanionBuilder =
    ConsiderItemsCompanion Function({
      Value<int> id,
      Value<int> sortNo,
      Value<String> title,
      Value<String> decisionA,
      Value<String> decisionB,
      Value<int> aOrB,
      Value<DateTime> startDt,
      Value<DateTime> deadlineDt,
      Value<int> evaluationFrequency,
    });

class $$ConsiderItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ConsiderItemsTable> {
  $$ConsiderItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortNo => $composableBuilder(
    column: $table.sortNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get decisionA => $composableBuilder(
    column: $table.decisionA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get decisionB => $composableBuilder(
    column: $table.decisionB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aOrB => $composableBuilder(
    column: $table.aOrB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDt => $composableBuilder(
    column: $table.startDt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deadlineDt => $composableBuilder(
    column: $table.deadlineDt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get evaluationFrequency => $composableBuilder(
    column: $table.evaluationFrequency,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConsiderItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConsiderItemsTable> {
  $$ConsiderItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortNo => $composableBuilder(
    column: $table.sortNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get decisionA => $composableBuilder(
    column: $table.decisionA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get decisionB => $composableBuilder(
    column: $table.decisionB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aOrB => $composableBuilder(
    column: $table.aOrB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDt => $composableBuilder(
    column: $table.startDt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deadlineDt => $composableBuilder(
    column: $table.deadlineDt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get evaluationFrequency => $composableBuilder(
    column: $table.evaluationFrequency,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConsiderItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConsiderItemsTable> {
  $$ConsiderItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sortNo =>
      $composableBuilder(column: $table.sortNo, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get decisionA =>
      $composableBuilder(column: $table.decisionA, builder: (column) => column);

  GeneratedColumn<String> get decisionB =>
      $composableBuilder(column: $table.decisionB, builder: (column) => column);

  GeneratedColumn<int> get aOrB =>
      $composableBuilder(column: $table.aOrB, builder: (column) => column);

  GeneratedColumn<DateTime> get startDt =>
      $composableBuilder(column: $table.startDt, builder: (column) => column);

  GeneratedColumn<DateTime> get deadlineDt => $composableBuilder(
    column: $table.deadlineDt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get evaluationFrequency => $composableBuilder(
    column: $table.evaluationFrequency,
    builder: (column) => column,
  );
}

class $$ConsiderItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConsiderItemsTable,
          ConsiderItem,
          $$ConsiderItemsTableFilterComposer,
          $$ConsiderItemsTableOrderingComposer,
          $$ConsiderItemsTableAnnotationComposer,
          $$ConsiderItemsTableCreateCompanionBuilder,
          $$ConsiderItemsTableUpdateCompanionBuilder,
          (
            ConsiderItem,
            BaseReferences<_$AppDatabase, $ConsiderItemsTable, ConsiderItem>,
          ),
          ConsiderItem,
          PrefetchHooks Function()
        > {
  $$ConsiderItemsTableTableManager(_$AppDatabase db, $ConsiderItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConsiderItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConsiderItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConsiderItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sortNo = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> decisionA = const Value.absent(),
                Value<String> decisionB = const Value.absent(),
                Value<int> aOrB = const Value.absent(),
                Value<DateTime> startDt = const Value.absent(),
                Value<DateTime> deadlineDt = const Value.absent(),
                Value<int> evaluationFrequency = const Value.absent(),
              }) => ConsiderItemsCompanion(
                id: id,
                sortNo: sortNo,
                title: title,
                decisionA: decisionA,
                decisionB: decisionB,
                aOrB: aOrB,
                startDt: startDt,
                deadlineDt: deadlineDt,
                evaluationFrequency: evaluationFrequency,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sortNo,
                required String title,
                required String decisionA,
                required String decisionB,
                Value<int> aOrB = const Value.absent(),
                required DateTime startDt,
                required DateTime deadlineDt,
                required int evaluationFrequency,
              }) => ConsiderItemsCompanion.insert(
                id: id,
                sortNo: sortNo,
                title: title,
                decisionA: decisionA,
                decisionB: decisionB,
                aOrB: aOrB,
                startDt: startDt,
                deadlineDt: deadlineDt,
                evaluationFrequency: evaluationFrequency,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConsiderItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConsiderItemsTable,
      ConsiderItem,
      $$ConsiderItemsTableFilterComposer,
      $$ConsiderItemsTableOrderingComposer,
      $$ConsiderItemsTableAnnotationComposer,
      $$ConsiderItemsTableCreateCompanionBuilder,
      $$ConsiderItemsTableUpdateCompanionBuilder,
      (
        ConsiderItem,
        BaseReferences<_$AppDatabase, $ConsiderItemsTable, ConsiderItem>,
      ),
      ConsiderItem,
      PrefetchHooks Function()
    >;
typedef $$ConsiderReasonsTableCreateCompanionBuilder =
    ConsiderReasonsCompanion Function({
      Value<int> id,
      required int considerItemId,
      required DateTime registerDt,
      required int sortNo,
      required String title,
      required int evaluation,
    });
typedef $$ConsiderReasonsTableUpdateCompanionBuilder =
    ConsiderReasonsCompanion Function({
      Value<int> id,
      Value<int> considerItemId,
      Value<DateTime> registerDt,
      Value<int> sortNo,
      Value<String> title,
      Value<int> evaluation,
    });

class $$ConsiderReasonsTableFilterComposer
    extends Composer<_$AppDatabase, $ConsiderReasonsTable> {
  $$ConsiderReasonsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get considerItemId => $composableBuilder(
    column: $table.considerItemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get registerDt => $composableBuilder(
    column: $table.registerDt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortNo => $composableBuilder(
    column: $table.sortNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get evaluation => $composableBuilder(
    column: $table.evaluation,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConsiderReasonsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConsiderReasonsTable> {
  $$ConsiderReasonsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get considerItemId => $composableBuilder(
    column: $table.considerItemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get registerDt => $composableBuilder(
    column: $table.registerDt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortNo => $composableBuilder(
    column: $table.sortNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get evaluation => $composableBuilder(
    column: $table.evaluation,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConsiderReasonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConsiderReasonsTable> {
  $$ConsiderReasonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get considerItemId => $composableBuilder(
    column: $table.considerItemId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get registerDt => $composableBuilder(
    column: $table.registerDt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortNo =>
      $composableBuilder(column: $table.sortNo, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get evaluation => $composableBuilder(
    column: $table.evaluation,
    builder: (column) => column,
  );
}

class $$ConsiderReasonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConsiderReasonsTable,
          ConsiderReason,
          $$ConsiderReasonsTableFilterComposer,
          $$ConsiderReasonsTableOrderingComposer,
          $$ConsiderReasonsTableAnnotationComposer,
          $$ConsiderReasonsTableCreateCompanionBuilder,
          $$ConsiderReasonsTableUpdateCompanionBuilder,
          (
            ConsiderReason,
            BaseReferences<
              _$AppDatabase,
              $ConsiderReasonsTable,
              ConsiderReason
            >,
          ),
          ConsiderReason,
          PrefetchHooks Function()
        > {
  $$ConsiderReasonsTableTableManager(
    _$AppDatabase db,
    $ConsiderReasonsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConsiderReasonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConsiderReasonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConsiderReasonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> considerItemId = const Value.absent(),
                Value<DateTime> registerDt = const Value.absent(),
                Value<int> sortNo = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> evaluation = const Value.absent(),
              }) => ConsiderReasonsCompanion(
                id: id,
                considerItemId: considerItemId,
                registerDt: registerDt,
                sortNo: sortNo,
                title: title,
                evaluation: evaluation,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int considerItemId,
                required DateTime registerDt,
                required int sortNo,
                required String title,
                required int evaluation,
              }) => ConsiderReasonsCompanion.insert(
                id: id,
                considerItemId: considerItemId,
                registerDt: registerDt,
                sortNo: sortNo,
                title: title,
                evaluation: evaluation,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConsiderReasonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConsiderReasonsTable,
      ConsiderReason,
      $$ConsiderReasonsTableFilterComposer,
      $$ConsiderReasonsTableOrderingComposer,
      $$ConsiderReasonsTableAnnotationComposer,
      $$ConsiderReasonsTableCreateCompanionBuilder,
      $$ConsiderReasonsTableUpdateCompanionBuilder,
      (
        ConsiderReason,
        BaseReferences<_$AppDatabase, $ConsiderReasonsTable, ConsiderReason>,
      ),
      ConsiderReason,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ConsiderItemsTableTableManager get considerItems =>
      $$ConsiderItemsTableTableManager(_db, _db.considerItems);
  $$ConsiderReasonsTableTableManager get considerReasons =>
      $$ConsiderReasonsTableTableManager(_db, _db.considerReasons);
}

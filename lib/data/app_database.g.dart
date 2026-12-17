// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LanguagesTable extends Languages
    with TableInfo<$LanguagesTable, Language> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LanguagesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dailyNewLimitMeta = const VerificationMeta(
    'dailyNewLimit',
  );
  @override
  late final GeneratedColumn<int> dailyNewLimit = GeneratedColumn<int>(
    'daily_new_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  @override
  List<GeneratedColumn> get $columns => [id, code, name, dailyNewLimit];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'languages';
  @override
  VerificationContext validateIntegrity(
    Insertable<Language> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('daily_new_limit')) {
      context.handle(
        _dailyNewLimitMeta,
        dailyNewLimit.isAcceptableOrUnknown(
          data['daily_new_limit']!,
          _dailyNewLimitMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Language map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Language(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dailyNewLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_new_limit'],
      )!,
    );
  }

  @override
  $LanguagesTable createAlias(String alias) {
    return $LanguagesTable(attachedDatabase, alias);
  }
}

class Language extends DataClass implements Insertable<Language> {
  final int id;
  final String code;
  final String name;
  final int dailyNewLimit;
  const Language({
    required this.id,
    required this.code,
    required this.name,
    required this.dailyNewLimit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['daily_new_limit'] = Variable<int>(dailyNewLimit);
    return map;
  }

  LanguagesCompanion toCompanion(bool nullToAbsent) {
    return LanguagesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      dailyNewLimit: Value(dailyNewLimit),
    );
  }

  factory Language.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Language(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      dailyNewLimit: serializer.fromJson<int>(json['dailyNewLimit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'dailyNewLimit': serializer.toJson<int>(dailyNewLimit),
    };
  }

  Language copyWith({
    int? id,
    String? code,
    String? name,
    int? dailyNewLimit,
  }) => Language(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    dailyNewLimit: dailyNewLimit ?? this.dailyNewLimit,
  );
  Language copyWithCompanion(LanguagesCompanion data) {
    return Language(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      dailyNewLimit: data.dailyNewLimit.present
          ? data.dailyNewLimit.value
          : this.dailyNewLimit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Language(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('dailyNewLimit: $dailyNewLimit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, code, name, dailyNewLimit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Language &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.dailyNewLimit == this.dailyNewLimit);
}

class LanguagesCompanion extends UpdateCompanion<Language> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<int> dailyNewLimit;
  const LanguagesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.dailyNewLimit = const Value.absent(),
  });
  LanguagesCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    this.dailyNewLimit = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<Language> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<int>? dailyNewLimit,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (dailyNewLimit != null) 'daily_new_limit': dailyNewLimit,
    });
  }

  LanguagesCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<int>? dailyNewLimit,
  }) {
    return LanguagesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      dailyNewLimit: dailyNewLimit ?? this.dailyNewLimit,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dailyNewLimit.present) {
      map['daily_new_limit'] = Variable<int>(dailyNewLimit.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LanguagesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('dailyNewLimit: $dailyNewLimit')
          ..write(')'))
        .toString();
  }
}

class $FlashCardsTable extends FlashCards
    with TableInfo<$FlashCardsTable, FlashCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlashCardsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _languageIdMeta = const VerificationMeta(
    'languageId',
  );
  @override
  late final GeneratedColumn<int> languageId = GeneratedColumn<int>(
    'language_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES languages (id)',
    ),
  );
  static const VerificationMeta _wordMeta = const VerificationMeta('word');
  @override
  late final GeneratedColumn<String> word = GeneratedColumn<String>(
    'word',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examplesMeta = const VerificationMeta(
    'examples',
  );
  @override
  late final GeneratedColumn<String> examples = GeneratedColumn<String>(
    'examples',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clozeSentenceMeta = const VerificationMeta(
    'clozeSentence',
  );
  @override
  late final GeneratedColumn<String> clozeSentence = GeneratedColumn<String>(
    'cloze_sentence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transcriptionMeta = const VerificationMeta(
    'transcription',
  );
  @override
  late final GeneratedColumn<String> transcription = GeneratedColumn<String>(
    'transcription',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usageNoteMeta = const VerificationMeta(
    'usageNote',
  );
  @override
  late final GeneratedColumn<String> usageNote = GeneratedColumn<String>(
    'usage_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _audioPathMeta = const VerificationMeta(
    'audioPath',
  );
  @override
  late final GeneratedColumn<String> audioPath = GeneratedColumn<String>(
    'audio_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdLocalDateMeta = const VerificationMeta(
    'createdLocalDate',
  );
  @override
  late final GeneratedColumn<String> createdLocalDate = GeneratedColumn<String>(
    'created_local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CardStage, int> stage =
      GeneratedColumn<int>(
        'stage',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      ).withConverter<CardStage>($FlashCardsTable.$converterstage);
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _easeMeta = const VerificationMeta('ease');
  @override
  late final GeneratedColumn<double> ease = GeneratedColumn<double>(
    'ease',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2.5),
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    languageId,
    word,
    translation,
    examples,
    clozeSentence,
    transcription,
    usageNote,
    audioPath,
    createdAt,
    createdLocalDate,
    stage,
    intervalDays,
    ease,
    dueAt,
    dueDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flash_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<FlashCard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('language_id')) {
      context.handle(
        _languageIdMeta,
        languageId.isAcceptableOrUnknown(data['language_id']!, _languageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_languageIdMeta);
    }
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    } else if (isInserting) {
      context.missing(_wordMeta);
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_translationMeta);
    }
    if (data.containsKey('examples')) {
      context.handle(
        _examplesMeta,
        examples.isAcceptableOrUnknown(data['examples']!, _examplesMeta),
      );
    } else if (isInserting) {
      context.missing(_examplesMeta);
    }
    if (data.containsKey('cloze_sentence')) {
      context.handle(
        _clozeSentenceMeta,
        clozeSentence.isAcceptableOrUnknown(
          data['cloze_sentence']!,
          _clozeSentenceMeta,
        ),
      );
    }
    if (data.containsKey('transcription')) {
      context.handle(
        _transcriptionMeta,
        transcription.isAcceptableOrUnknown(
          data['transcription']!,
          _transcriptionMeta,
        ),
      );
    }
    if (data.containsKey('usage_note')) {
      context.handle(
        _usageNoteMeta,
        usageNote.isAcceptableOrUnknown(data['usage_note']!, _usageNoteMeta),
      );
    }
    if (data.containsKey('audio_path')) {
      context.handle(
        _audioPathMeta,
        audioPath.isAcceptableOrUnknown(data['audio_path']!, _audioPathMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_local_date')) {
      context.handle(
        _createdLocalDateMeta,
        createdLocalDate.isAcceptableOrUnknown(
          data['created_local_date']!,
          _createdLocalDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdLocalDateMeta);
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('ease')) {
      context.handle(
        _easeMeta,
        ease.isAcceptableOrUnknown(data['ease']!, _easeMeta),
      );
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FlashCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlashCard(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      languageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}language_id'],
      )!,
      word: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word'],
      )!,
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      )!,
      examples: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}examples'],
      )!,
      clozeSentence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cloze_sentence'],
      ),
      transcription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transcription'],
      ),
      usageNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}usage_note'],
      ),
      audioPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      createdLocalDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_local_date'],
      )!,
      stage: $FlashCardsTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}stage'],
        )!,
      ),
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      ease: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ease'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      ),
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      ),
    );
  }

  @override
  $FlashCardsTable createAlias(String alias) {
    return $FlashCardsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CardStage, int, int> $converterstage =
      const EnumIndexConverter<CardStage>(CardStage.values);
}

class FlashCard extends DataClass implements Insertable<FlashCard> {
  final int id;
  final int languageId;
  final String word;
  final String translation;
  final String examples;
  final String? clozeSentence;
  final String? transcription;
  final String? usageNote;
  final String? audioPath;
  final DateTime createdAt;
  final String createdLocalDate;
  final CardStage stage;
  final int intervalDays;
  final double ease;
  final DateTime? dueAt;
  final String? dueDate;
  const FlashCard({
    required this.id,
    required this.languageId,
    required this.word,
    required this.translation,
    required this.examples,
    this.clozeSentence,
    this.transcription,
    this.usageNote,
    this.audioPath,
    required this.createdAt,
    required this.createdLocalDate,
    required this.stage,
    required this.intervalDays,
    required this.ease,
    this.dueAt,
    this.dueDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['language_id'] = Variable<int>(languageId);
    map['word'] = Variable<String>(word);
    map['translation'] = Variable<String>(translation);
    map['examples'] = Variable<String>(examples);
    if (!nullToAbsent || clozeSentence != null) {
      map['cloze_sentence'] = Variable<String>(clozeSentence);
    }
    if (!nullToAbsent || transcription != null) {
      map['transcription'] = Variable<String>(transcription);
    }
    if (!nullToAbsent || usageNote != null) {
      map['usage_note'] = Variable<String>(usageNote);
    }
    if (!nullToAbsent || audioPath != null) {
      map['audio_path'] = Variable<String>(audioPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['created_local_date'] = Variable<String>(createdLocalDate);
    {
      map['stage'] = Variable<int>(
        $FlashCardsTable.$converterstage.toSql(stage),
      );
    }
    map['interval_days'] = Variable<int>(intervalDays);
    map['ease'] = Variable<double>(ease);
    if (!nullToAbsent || dueAt != null) {
      map['due_at'] = Variable<DateTime>(dueAt);
    }
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<String>(dueDate);
    }
    return map;
  }

  FlashCardsCompanion toCompanion(bool nullToAbsent) {
    return FlashCardsCompanion(
      id: Value(id),
      languageId: Value(languageId),
      word: Value(word),
      translation: Value(translation),
      examples: Value(examples),
      clozeSentence: clozeSentence == null && nullToAbsent
          ? const Value.absent()
          : Value(clozeSentence),
      transcription: transcription == null && nullToAbsent
          ? const Value.absent()
          : Value(transcription),
      usageNote: usageNote == null && nullToAbsent
          ? const Value.absent()
          : Value(usageNote),
      audioPath: audioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(audioPath),
      createdAt: Value(createdAt),
      createdLocalDate: Value(createdLocalDate),
      stage: Value(stage),
      intervalDays: Value(intervalDays),
      ease: Value(ease),
      dueAt: dueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(dueAt),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
    );
  }

  factory FlashCard.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlashCard(
      id: serializer.fromJson<int>(json['id']),
      languageId: serializer.fromJson<int>(json['languageId']),
      word: serializer.fromJson<String>(json['word']),
      translation: serializer.fromJson<String>(json['translation']),
      examples: serializer.fromJson<String>(json['examples']),
      clozeSentence: serializer.fromJson<String?>(json['clozeSentence']),
      transcription: serializer.fromJson<String?>(json['transcription']),
      usageNote: serializer.fromJson<String?>(json['usageNote']),
      audioPath: serializer.fromJson<String?>(json['audioPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      createdLocalDate: serializer.fromJson<String>(json['createdLocalDate']),
      stage: $FlashCardsTable.$converterstage.fromJson(
        serializer.fromJson<int>(json['stage']),
      ),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      ease: serializer.fromJson<double>(json['ease']),
      dueAt: serializer.fromJson<DateTime?>(json['dueAt']),
      dueDate: serializer.fromJson<String?>(json['dueDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'languageId': serializer.toJson<int>(languageId),
      'word': serializer.toJson<String>(word),
      'translation': serializer.toJson<String>(translation),
      'examples': serializer.toJson<String>(examples),
      'clozeSentence': serializer.toJson<String?>(clozeSentence),
      'transcription': serializer.toJson<String?>(transcription),
      'usageNote': serializer.toJson<String?>(usageNote),
      'audioPath': serializer.toJson<String?>(audioPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'createdLocalDate': serializer.toJson<String>(createdLocalDate),
      'stage': serializer.toJson<int>(
        $FlashCardsTable.$converterstage.toJson(stage),
      ),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'ease': serializer.toJson<double>(ease),
      'dueAt': serializer.toJson<DateTime?>(dueAt),
      'dueDate': serializer.toJson<String?>(dueDate),
    };
  }

  FlashCard copyWith({
    int? id,
    int? languageId,
    String? word,
    String? translation,
    String? examples,
    Value<String?> clozeSentence = const Value.absent(),
    Value<String?> transcription = const Value.absent(),
    Value<String?> usageNote = const Value.absent(),
    Value<String?> audioPath = const Value.absent(),
    DateTime? createdAt,
    String? createdLocalDate,
    CardStage? stage,
    int? intervalDays,
    double? ease,
    Value<DateTime?> dueAt = const Value.absent(),
    Value<String?> dueDate = const Value.absent(),
  }) => FlashCard(
    id: id ?? this.id,
    languageId: languageId ?? this.languageId,
    word: word ?? this.word,
    translation: translation ?? this.translation,
    examples: examples ?? this.examples,
    clozeSentence: clozeSentence.present
        ? clozeSentence.value
        : this.clozeSentence,
    transcription: transcription.present
        ? transcription.value
        : this.transcription,
    usageNote: usageNote.present ? usageNote.value : this.usageNote,
    audioPath: audioPath.present ? audioPath.value : this.audioPath,
    createdAt: createdAt ?? this.createdAt,
    createdLocalDate: createdLocalDate ?? this.createdLocalDate,
    stage: stage ?? this.stage,
    intervalDays: intervalDays ?? this.intervalDays,
    ease: ease ?? this.ease,
    dueAt: dueAt.present ? dueAt.value : this.dueAt,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
  );
  FlashCard copyWithCompanion(FlashCardsCompanion data) {
    return FlashCard(
      id: data.id.present ? data.id.value : this.id,
      languageId: data.languageId.present
          ? data.languageId.value
          : this.languageId,
      word: data.word.present ? data.word.value : this.word,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
      examples: data.examples.present ? data.examples.value : this.examples,
      clozeSentence: data.clozeSentence.present
          ? data.clozeSentence.value
          : this.clozeSentence,
      transcription: data.transcription.present
          ? data.transcription.value
          : this.transcription,
      usageNote: data.usageNote.present ? data.usageNote.value : this.usageNote,
      audioPath: data.audioPath.present ? data.audioPath.value : this.audioPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      createdLocalDate: data.createdLocalDate.present
          ? data.createdLocalDate.value
          : this.createdLocalDate,
      stage: data.stage.present ? data.stage.value : this.stage,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      ease: data.ease.present ? data.ease.value : this.ease,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlashCard(')
          ..write('id: $id, ')
          ..write('languageId: $languageId, ')
          ..write('word: $word, ')
          ..write('translation: $translation, ')
          ..write('examples: $examples, ')
          ..write('clozeSentence: $clozeSentence, ')
          ..write('transcription: $transcription, ')
          ..write('usageNote: $usageNote, ')
          ..write('audioPath: $audioPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdLocalDate: $createdLocalDate, ')
          ..write('stage: $stage, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('ease: $ease, ')
          ..write('dueAt: $dueAt, ')
          ..write('dueDate: $dueDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    languageId,
    word,
    translation,
    examples,
    clozeSentence,
    transcription,
    usageNote,
    audioPath,
    createdAt,
    createdLocalDate,
    stage,
    intervalDays,
    ease,
    dueAt,
    dueDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlashCard &&
          other.id == this.id &&
          other.languageId == this.languageId &&
          other.word == this.word &&
          other.translation == this.translation &&
          other.examples == this.examples &&
          other.clozeSentence == this.clozeSentence &&
          other.transcription == this.transcription &&
          other.usageNote == this.usageNote &&
          other.audioPath == this.audioPath &&
          other.createdAt == this.createdAt &&
          other.createdLocalDate == this.createdLocalDate &&
          other.stage == this.stage &&
          other.intervalDays == this.intervalDays &&
          other.ease == this.ease &&
          other.dueAt == this.dueAt &&
          other.dueDate == this.dueDate);
}

class FlashCardsCompanion extends UpdateCompanion<FlashCard> {
  final Value<int> id;
  final Value<int> languageId;
  final Value<String> word;
  final Value<String> translation;
  final Value<String> examples;
  final Value<String?> clozeSentence;
  final Value<String?> transcription;
  final Value<String?> usageNote;
  final Value<String?> audioPath;
  final Value<DateTime> createdAt;
  final Value<String> createdLocalDate;
  final Value<CardStage> stage;
  final Value<int> intervalDays;
  final Value<double> ease;
  final Value<DateTime?> dueAt;
  final Value<String?> dueDate;
  const FlashCardsCompanion({
    this.id = const Value.absent(),
    this.languageId = const Value.absent(),
    this.word = const Value.absent(),
    this.translation = const Value.absent(),
    this.examples = const Value.absent(),
    this.clozeSentence = const Value.absent(),
    this.transcription = const Value.absent(),
    this.usageNote = const Value.absent(),
    this.audioPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdLocalDate = const Value.absent(),
    this.stage = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.ease = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.dueDate = const Value.absent(),
  });
  FlashCardsCompanion.insert({
    this.id = const Value.absent(),
    required int languageId,
    required String word,
    required String translation,
    required String examples,
    this.clozeSentence = const Value.absent(),
    this.transcription = const Value.absent(),
    this.usageNote = const Value.absent(),
    this.audioPath = const Value.absent(),
    required DateTime createdAt,
    required String createdLocalDate,
    this.stage = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.ease = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.dueDate = const Value.absent(),
  }) : languageId = Value(languageId),
       word = Value(word),
       translation = Value(translation),
       examples = Value(examples),
       createdAt = Value(createdAt),
       createdLocalDate = Value(createdLocalDate);
  static Insertable<FlashCard> custom({
    Expression<int>? id,
    Expression<int>? languageId,
    Expression<String>? word,
    Expression<String>? translation,
    Expression<String>? examples,
    Expression<String>? clozeSentence,
    Expression<String>? transcription,
    Expression<String>? usageNote,
    Expression<String>? audioPath,
    Expression<DateTime>? createdAt,
    Expression<String>? createdLocalDate,
    Expression<int>? stage,
    Expression<int>? intervalDays,
    Expression<double>? ease,
    Expression<DateTime>? dueAt,
    Expression<String>? dueDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (languageId != null) 'language_id': languageId,
      if (word != null) 'word': word,
      if (translation != null) 'translation': translation,
      if (examples != null) 'examples': examples,
      if (clozeSentence != null) 'cloze_sentence': clozeSentence,
      if (transcription != null) 'transcription': transcription,
      if (usageNote != null) 'usage_note': usageNote,
      if (audioPath != null) 'audio_path': audioPath,
      if (createdAt != null) 'created_at': createdAt,
      if (createdLocalDate != null) 'created_local_date': createdLocalDate,
      if (stage != null) 'stage': stage,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (ease != null) 'ease': ease,
      if (dueAt != null) 'due_at': dueAt,
      if (dueDate != null) 'due_date': dueDate,
    });
  }

  FlashCardsCompanion copyWith({
    Value<int>? id,
    Value<int>? languageId,
    Value<String>? word,
    Value<String>? translation,
    Value<String>? examples,
    Value<String?>? clozeSentence,
    Value<String?>? transcription,
    Value<String?>? usageNote,
    Value<String?>? audioPath,
    Value<DateTime>? createdAt,
    Value<String>? createdLocalDate,
    Value<CardStage>? stage,
    Value<int>? intervalDays,
    Value<double>? ease,
    Value<DateTime?>? dueAt,
    Value<String?>? dueDate,
  }) {
    return FlashCardsCompanion(
      id: id ?? this.id,
      languageId: languageId ?? this.languageId,
      word: word ?? this.word,
      translation: translation ?? this.translation,
      examples: examples ?? this.examples,
      clozeSentence: clozeSentence ?? this.clozeSentence,
      transcription: transcription ?? this.transcription,
      usageNote: usageNote ?? this.usageNote,
      audioPath: audioPath ?? this.audioPath,
      createdAt: createdAt ?? this.createdAt,
      createdLocalDate: createdLocalDate ?? this.createdLocalDate,
      stage: stage ?? this.stage,
      intervalDays: intervalDays ?? this.intervalDays,
      ease: ease ?? this.ease,
      dueAt: dueAt ?? this.dueAt,
      dueDate: dueDate ?? this.dueDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (languageId.present) {
      map['language_id'] = Variable<int>(languageId.value);
    }
    if (word.present) {
      map['word'] = Variable<String>(word.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (examples.present) {
      map['examples'] = Variable<String>(examples.value);
    }
    if (clozeSentence.present) {
      map['cloze_sentence'] = Variable<String>(clozeSentence.value);
    }
    if (transcription.present) {
      map['transcription'] = Variable<String>(transcription.value);
    }
    if (usageNote.present) {
      map['usage_note'] = Variable<String>(usageNote.value);
    }
    if (audioPath.present) {
      map['audio_path'] = Variable<String>(audioPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (createdLocalDate.present) {
      map['created_local_date'] = Variable<String>(createdLocalDate.value);
    }
    if (stage.present) {
      map['stage'] = Variable<int>(
        $FlashCardsTable.$converterstage.toSql(stage.value),
      );
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (ease.present) {
      map['ease'] = Variable<double>(ease.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlashCardsCompanion(')
          ..write('id: $id, ')
          ..write('languageId: $languageId, ')
          ..write('word: $word, ')
          ..write('translation: $translation, ')
          ..write('examples: $examples, ')
          ..write('clozeSentence: $clozeSentence, ')
          ..write('transcription: $transcription, ')
          ..write('usageNote: $usageNote, ')
          ..write('audioPath: $audioPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdLocalDate: $createdLocalDate, ')
          ..write('stage: $stage, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('ease: $ease, ')
          ..write('dueAt: $dueAt, ')
          ..write('dueDate: $dueDate')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LanguagesTable languages = $LanguagesTable(this);
  late final $FlashCardsTable flashCards = $FlashCardsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [languages, flashCards];
}

typedef $$LanguagesTableCreateCompanionBuilder = LanguagesCompanion Function({
  Value<int> id,
  required String code,
  required String name,
  Value<int> dailyNewLimit,
});
typedef $$LanguagesTableUpdateCompanionBuilder = LanguagesCompanion Function({
  Value<int> id,
  Value<String> code,
  Value<String> name,
  Value<int> dailyNewLimit,
});

final class $$LanguagesTableReferences
    extends BaseReferences<_$AppDatabase, $LanguagesTable, Language> {
  $$LanguagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FlashCardsTable, List<FlashCard>>
  _flashCardsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.flashCards,
    aliasName: 'languages__id__flash_cards__language_id',
  );

  $$FlashCardsTableProcessedTableManager get flashCardsRefs {
    final manager = $$FlashCardsTableTableManager(
      $_db,
      $_db.flashCards,
    ).filter((f) => f.languageId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_flashCardsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LanguagesTableFilterComposer
    extends Composer<_$AppDatabase, $LanguagesTable> {
  $$LanguagesTableFilterComposer({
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

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyNewLimit => $composableBuilder(
    column: $table.dailyNewLimit,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> flashCardsRefs(
    Expression<bool> Function($$FlashCardsTableFilterComposer f) f,
  ) {
    final $$FlashCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flashCards,
      getReferencedColumn: (t) => t.languageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashCardsTableFilterComposer(
            $db: $db,
            $table: $db.flashCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LanguagesTableOrderingComposer
    extends Composer<_$AppDatabase, $LanguagesTable> {
  $$LanguagesTableOrderingComposer({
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

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyNewLimit => $composableBuilder(
    column: $table.dailyNewLimit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LanguagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LanguagesTable> {
  $$LanguagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get dailyNewLimit => $composableBuilder(
    column: $table.dailyNewLimit,
    builder: (column) => column,
  );

  Expression<T> flashCardsRefs<T extends Object>(
    Expression<T> Function($$FlashCardsTableAnnotationComposer a) f,
  ) {
    final $$FlashCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flashCards,
      getReferencedColumn: (t) => t.languageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.flashCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LanguagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LanguagesTable,
          Language,
          $$LanguagesTableFilterComposer,
          $$LanguagesTableOrderingComposer,
          $$LanguagesTableAnnotationComposer,
          $$LanguagesTableCreateCompanionBuilder,
          $$LanguagesTableUpdateCompanionBuilder,
          (Language, $$LanguagesTableReferences),
          Language,
          PrefetchHooks Function({bool flashCardsRefs})
        > {
  $$LanguagesTableTableManager(_$AppDatabase db, $LanguagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LanguagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LanguagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LanguagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> dailyNewLimit = const Value.absent(),
              }) => LanguagesCompanion(
                id: id,
                code: code,
                name: name,
                dailyNewLimit: dailyNewLimit,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                Value<int> dailyNewLimit = const Value.absent(),
              }) => LanguagesCompanion.insert(
                id: id,
                code: code,
                name: name,
                dailyNewLimit: dailyNewLimit,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LanguagesTable, Language>(table),
                  $$LanguagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({flashCardsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (flashCardsRefs) db.flashCards],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (flashCardsRefs)
                    await $_getPrefetchedDataByColumns<
                      Language,
                      $LanguagesTable,
                      FlashCard,
                      $FlashCardsTable
                    >(
                      currentTable: table,
                      referencedTable: $$LanguagesTableReferences
                          ._flashCardsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LanguagesTableReferences(
                            db,
                            table,
                            p0,
                          ).flashCardsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'language_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$LanguagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LanguagesTable,
      Language,
      $$LanguagesTableFilterComposer,
      $$LanguagesTableOrderingComposer,
      $$LanguagesTableAnnotationComposer,
      $$LanguagesTableCreateCompanionBuilder,
      $$LanguagesTableUpdateCompanionBuilder,
      (Language, $$LanguagesTableReferences),
      Language,
      PrefetchHooks Function({bool flashCardsRefs})
    >;
typedef $$FlashCardsTableCreateCompanionBuilder = FlashCardsCompanion Function({
  Value<int> id,
  required int languageId,
  required String word,
  required String translation,
  required String examples,
  Value<String?> clozeSentence,
  Value<String?> transcription,
  Value<String?> usageNote,
  Value<String?> audioPath,
  required DateTime createdAt,
  required String createdLocalDate,
  Value<CardStage> stage,
  Value<int> intervalDays,
  Value<double> ease,
  Value<DateTime?> dueAt,
  Value<String?> dueDate,
});
typedef $$FlashCardsTableUpdateCompanionBuilder = FlashCardsCompanion Function({
  Value<int> id,
  Value<int> languageId,
  Value<String> word,
  Value<String> translation,
  Value<String> examples,
  Value<String?> clozeSentence,
  Value<String?> transcription,
  Value<String?> usageNote,
  Value<String?> audioPath,
  Value<DateTime> createdAt,
  Value<String> createdLocalDate,
  Value<CardStage> stage,
  Value<int> intervalDays,
  Value<double> ease,
  Value<DateTime?> dueAt,
  Value<String?> dueDate,
});

final class $$FlashCardsTableReferences
    extends BaseReferences<_$AppDatabase, $FlashCardsTable, FlashCard> {
  $$FlashCardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LanguagesTable _languageIdTable(_$AppDatabase db) =>
      db.languages.createAlias('flash_cards__language_id__languages__id');

  $$LanguagesTableProcessedTableManager get languageId {
    final $_column = $_itemColumn<int>('language_id')!;

    final manager = $$LanguagesTableTableManager(
      $_db,
      $_db.languages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_languageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FlashCardsTableFilterComposer
    extends Composer<_$AppDatabase, $FlashCardsTable> {
  $$FlashCardsTableFilterComposer({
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

  ColumnFilters<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get examples => $composableBuilder(
    column: $table.examples,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clozeSentence => $composableBuilder(
    column: $table.clozeSentence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transcription => $composableBuilder(
    column: $table.transcription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get usageNote => $composableBuilder(
    column: $table.usageNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioPath => $composableBuilder(
    column: $table.audioPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdLocalDate => $composableBuilder(
    column: $table.createdLocalDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CardStage, CardStage, int> get stage =>
      $composableBuilder(
        column: $table.stage,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ease => $composableBuilder(
    column: $table.ease,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  $$LanguagesTableFilterComposer get languageId {
    final $$LanguagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.languageId,
      referencedTable: $db.languages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguagesTableFilterComposer(
            $db: $db,
            $table: $db.languages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlashCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $FlashCardsTable> {
  $$FlashCardsTableOrderingComposer({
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

  ColumnOrderings<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get examples => $composableBuilder(
    column: $table.examples,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clozeSentence => $composableBuilder(
    column: $table.clozeSentence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transcription => $composableBuilder(
    column: $table.transcription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get usageNote => $composableBuilder(
    column: $table.usageNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioPath => $composableBuilder(
    column: $table.audioPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdLocalDate => $composableBuilder(
    column: $table.createdLocalDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ease => $composableBuilder(
    column: $table.ease,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  $$LanguagesTableOrderingComposer get languageId {
    final $$LanguagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.languageId,
      referencedTable: $db.languages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguagesTableOrderingComposer(
            $db: $db,
            $table: $db.languages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlashCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlashCardsTable> {
  $$FlashCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get examples =>
      $composableBuilder(column: $table.examples, builder: (column) => column);

  GeneratedColumn<String> get clozeSentence => $composableBuilder(
    column: $table.clozeSentence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transcription => $composableBuilder(
    column: $table.transcription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get usageNote =>
      $composableBuilder(column: $table.usageNote, builder: (column) => column);

  GeneratedColumn<String> get audioPath =>
      $composableBuilder(column: $table.audioPath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get createdLocalDate => $composableBuilder(
    column: $table.createdLocalDate,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<CardStage, int> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ease =>
      $composableBuilder(column: $table.ease, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  $$LanguagesTableAnnotationComposer get languageId {
    final $$LanguagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.languageId,
      referencedTable: $db.languages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguagesTableAnnotationComposer(
            $db: $db,
            $table: $db.languages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlashCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlashCardsTable,
          FlashCard,
          $$FlashCardsTableFilterComposer,
          $$FlashCardsTableOrderingComposer,
          $$FlashCardsTableAnnotationComposer,
          $$FlashCardsTableCreateCompanionBuilder,
          $$FlashCardsTableUpdateCompanionBuilder,
          (FlashCard, $$FlashCardsTableReferences),
          FlashCard,
          PrefetchHooks Function({bool languageId})
        > {
  $$FlashCardsTableTableManager(_$AppDatabase db, $FlashCardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlashCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlashCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlashCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> languageId = const Value.absent(),
                Value<String> word = const Value.absent(),
                Value<String> translation = const Value.absent(),
                Value<String> examples = const Value.absent(),
                Value<String?> clozeSentence = const Value.absent(),
                Value<String?> transcription = const Value.absent(),
                Value<String?> usageNote = const Value.absent(),
                Value<String?> audioPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> createdLocalDate = const Value.absent(),
                Value<CardStage> stage = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<double> ease = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
                Value<String?> dueDate = const Value.absent(),
              }) => FlashCardsCompanion(
                id: id,
                languageId: languageId,
                word: word,
                translation: translation,
                examples: examples,
                clozeSentence: clozeSentence,
                transcription: transcription,
                usageNote: usageNote,
                audioPath: audioPath,
                createdAt: createdAt,
                createdLocalDate: createdLocalDate,
                stage: stage,
                intervalDays: intervalDays,
                ease: ease,
                dueAt: dueAt,
                dueDate: dueDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int languageId,
                required String word,
                required String translation,
                required String examples,
                Value<String?> clozeSentence = const Value.absent(),
                Value<String?> transcription = const Value.absent(),
                Value<String?> usageNote = const Value.absent(),
                Value<String?> audioPath = const Value.absent(),
                required DateTime createdAt,
                required String createdLocalDate,
                Value<CardStage> stage = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<double> ease = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
                Value<String?> dueDate = const Value.absent(),
              }) => FlashCardsCompanion.insert(
                id: id,
                languageId: languageId,
                word: word,
                translation: translation,
                examples: examples,
                clozeSentence: clozeSentence,
                transcription: transcription,
                usageNote: usageNote,
                audioPath: audioPath,
                createdAt: createdAt,
                createdLocalDate: createdLocalDate,
                stage: stage,
                intervalDays: intervalDays,
                ease: ease,
                dueAt: dueAt,
                dueDate: dueDate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FlashCardsTable, FlashCard>(table),
                  $$FlashCardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({languageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (languageId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.languageId,
                        referencedTable: $$FlashCardsTableReferences
                            ._languageIdTable(db),
                        referencedColumn: $$FlashCardsTableReferences
                            ._languageIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FlashCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlashCardsTable,
      FlashCard,
      $$FlashCardsTableFilterComposer,
      $$FlashCardsTableOrderingComposer,
      $$FlashCardsTableAnnotationComposer,
      $$FlashCardsTableCreateCompanionBuilder,
      $$FlashCardsTableUpdateCompanionBuilder,
      (FlashCard, $$FlashCardsTableReferences),
      FlashCard,
      PrefetchHooks Function({bool languageId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LanguagesTableTableManager get languages =>
      $$LanguagesTableTableManager(_db, _db.languages);
  $$FlashCardsTableTableManager get flashCards =>
      $$FlashCardsTableTableManager(_db, _db.flashCards);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $LevelsTable extends Levels with TableInfo<$LevelsTable, LevelsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LevelsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patternJsonMeta =
      const VerificationMeta('patternJson');
  @override
  late final GeneratedColumn<String> patternJson = GeneratedColumn<String>(
      'pattern_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _goldMsMeta = const VerificationMeta('goldMs');
  @override
  late final GeneratedColumn<int> goldMs = GeneratedColumn<int>(
      'gold_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _silverMsMeta =
      const VerificationMeta('silverMs');
  @override
  late final GeneratedColumn<int> silverMs = GeneratedColumn<int>(
      'silver_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _unlockedMeta =
      const VerificationMeta('unlocked');
  @override
  late final GeneratedColumn<bool> unlocked = GeneratedColumn<bool>(
      'unlocked', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("unlocked" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _bestMsMeta = const VerificationMeta('bestMs');
  @override
  late final GeneratedColumn<int> bestMs = GeneratedColumn<int>(
      'best_ms', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _bestStarsMeta =
      const VerificationMeta('bestStars');
  @override
  late final GeneratedColumn<int> bestStars = GeneratedColumn<int>(
      'best_stars', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, patternJson, goldMs, silverMs, unlocked, bestMs, bestStars];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'levels';
  @override
  VerificationContext validateIntegrity(Insertable<LevelsData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('pattern_json')) {
      context.handle(
          _patternJsonMeta,
          patternJson.isAcceptableOrUnknown(
              data['pattern_json']!, _patternJsonMeta));
    } else if (isInserting) {
      context.missing(_patternJsonMeta);
    }
    if (data.containsKey('gold_ms')) {
      context.handle(_goldMsMeta,
          goldMs.isAcceptableOrUnknown(data['gold_ms']!, _goldMsMeta));
    } else if (isInserting) {
      context.missing(_goldMsMeta);
    }
    if (data.containsKey('silver_ms')) {
      context.handle(_silverMsMeta,
          silverMs.isAcceptableOrUnknown(data['silver_ms']!, _silverMsMeta));
    } else if (isInserting) {
      context.missing(_silverMsMeta);
    }
    if (data.containsKey('unlocked')) {
      context.handle(_unlockedMeta,
          unlocked.isAcceptableOrUnknown(data['unlocked']!, _unlockedMeta));
    }
    if (data.containsKey('best_ms')) {
      context.handle(_bestMsMeta,
          bestMs.isAcceptableOrUnknown(data['best_ms']!, _bestMsMeta));
    }
    if (data.containsKey('best_stars')) {
      context.handle(_bestStarsMeta,
          bestStars.isAcceptableOrUnknown(data['best_stars']!, _bestStarsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LevelsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LevelsData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      patternJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pattern_json'])!,
      goldMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}gold_ms'])!,
      silverMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}silver_ms'])!,
      unlocked: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}unlocked'])!,
      bestMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}best_ms']),
      bestStars: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}best_stars'])!,
    );
  }

  @override
  $LevelsTable createAlias(String alias) {
    return $LevelsTable(attachedDatabase, alias);
  }
}

class LevelsData extends DataClass implements Insertable<LevelsData> {
  final int id;
  final String name;
  final String patternJson;
  final int goldMs;
  final int silverMs;
  final bool unlocked;
  final int? bestMs;
  final int bestStars;
  const LevelsData(
      {required this.id,
      required this.name,
      required this.patternJson,
      required this.goldMs,
      required this.silverMs,
      required this.unlocked,
      this.bestMs,
      required this.bestStars});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['pattern_json'] = Variable<String>(patternJson);
    map['gold_ms'] = Variable<int>(goldMs);
    map['silver_ms'] = Variable<int>(silverMs);
    map['unlocked'] = Variable<bool>(unlocked);
    if (!nullToAbsent || bestMs != null) {
      map['best_ms'] = Variable<int>(bestMs);
    }
    map['best_stars'] = Variable<int>(bestStars);
    return map;
  }

  LevelsCompanion toCompanion(bool nullToAbsent) {
    return LevelsCompanion(
      id: Value(id),
      name: Value(name),
      patternJson: Value(patternJson),
      goldMs: Value(goldMs),
      silverMs: Value(silverMs),
      unlocked: Value(unlocked),
      bestMs:
          bestMs == null && nullToAbsent ? const Value.absent() : Value(bestMs),
      bestStars: Value(bestStars),
    );
  }

  factory LevelsData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LevelsData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      patternJson: serializer.fromJson<String>(json['patternJson']),
      goldMs: serializer.fromJson<int>(json['goldMs']),
      silverMs: serializer.fromJson<int>(json['silverMs']),
      unlocked: serializer.fromJson<bool>(json['unlocked']),
      bestMs: serializer.fromJson<int?>(json['bestMs']),
      bestStars: serializer.fromJson<int>(json['bestStars']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'patternJson': serializer.toJson<String>(patternJson),
      'goldMs': serializer.toJson<int>(goldMs),
      'silverMs': serializer.toJson<int>(silverMs),
      'unlocked': serializer.toJson<bool>(unlocked),
      'bestMs': serializer.toJson<int?>(bestMs),
      'bestStars': serializer.toJson<int>(bestStars),
    };
  }

  LevelsData copyWith(
          {int? id,
          String? name,
          String? patternJson,
          int? goldMs,
          int? silverMs,
          bool? unlocked,
          Value<int?> bestMs = const Value.absent(),
          int? bestStars}) =>
      LevelsData(
        id: id ?? this.id,
        name: name ?? this.name,
        patternJson: patternJson ?? this.patternJson,
        goldMs: goldMs ?? this.goldMs,
        silverMs: silverMs ?? this.silverMs,
        unlocked: unlocked ?? this.unlocked,
        bestMs: bestMs.present ? bestMs.value : this.bestMs,
        bestStars: bestStars ?? this.bestStars,
      );
  LevelsData copyWithCompanion(LevelsCompanion data) {
    return LevelsData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      patternJson:
          data.patternJson.present ? data.patternJson.value : this.patternJson,
      goldMs: data.goldMs.present ? data.goldMs.value : this.goldMs,
      silverMs: data.silverMs.present ? data.silverMs.value : this.silverMs,
      unlocked: data.unlocked.present ? data.unlocked.value : this.unlocked,
      bestMs: data.bestMs.present ? data.bestMs.value : this.bestMs,
      bestStars: data.bestStars.present ? data.bestStars.value : this.bestStars,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LevelsData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('patternJson: $patternJson, ')
          ..write('goldMs: $goldMs, ')
          ..write('silverMs: $silverMs, ')
          ..write('unlocked: $unlocked, ')
          ..write('bestMs: $bestMs, ')
          ..write('bestStars: $bestStars')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, name, patternJson, goldMs, silverMs, unlocked, bestMs, bestStars);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LevelsData &&
          other.id == this.id &&
          other.name == this.name &&
          other.patternJson == this.patternJson &&
          other.goldMs == this.goldMs &&
          other.silverMs == this.silverMs &&
          other.unlocked == this.unlocked &&
          other.bestMs == this.bestMs &&
          other.bestStars == this.bestStars);
}

class LevelsCompanion extends UpdateCompanion<LevelsData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> patternJson;
  final Value<int> goldMs;
  final Value<int> silverMs;
  final Value<bool> unlocked;
  final Value<int?> bestMs;
  final Value<int> bestStars;
  const LevelsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.patternJson = const Value.absent(),
    this.goldMs = const Value.absent(),
    this.silverMs = const Value.absent(),
    this.unlocked = const Value.absent(),
    this.bestMs = const Value.absent(),
    this.bestStars = const Value.absent(),
  });
  LevelsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String patternJson,
    required int goldMs,
    required int silverMs,
    this.unlocked = const Value.absent(),
    this.bestMs = const Value.absent(),
    this.bestStars = const Value.absent(),
  })  : name = Value(name),
        patternJson = Value(patternJson),
        goldMs = Value(goldMs),
        silverMs = Value(silverMs);
  static Insertable<LevelsData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? patternJson,
    Expression<int>? goldMs,
    Expression<int>? silverMs,
    Expression<bool>? unlocked,
    Expression<int>? bestMs,
    Expression<int>? bestStars,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (patternJson != null) 'pattern_json': patternJson,
      if (goldMs != null) 'gold_ms': goldMs,
      if (silverMs != null) 'silver_ms': silverMs,
      if (unlocked != null) 'unlocked': unlocked,
      if (bestMs != null) 'best_ms': bestMs,
      if (bestStars != null) 'best_stars': bestStars,
    });
  }

  LevelsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? patternJson,
      Value<int>? goldMs,
      Value<int>? silverMs,
      Value<bool>? unlocked,
      Value<int?>? bestMs,
      Value<int>? bestStars}) {
    return LevelsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      patternJson: patternJson ?? this.patternJson,
      goldMs: goldMs ?? this.goldMs,
      silverMs: silverMs ?? this.silverMs,
      unlocked: unlocked ?? this.unlocked,
      bestMs: bestMs ?? this.bestMs,
      bestStars: bestStars ?? this.bestStars,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (patternJson.present) {
      map['pattern_json'] = Variable<String>(patternJson.value);
    }
    if (goldMs.present) {
      map['gold_ms'] = Variable<int>(goldMs.value);
    }
    if (silverMs.present) {
      map['silver_ms'] = Variable<int>(silverMs.value);
    }
    if (unlocked.present) {
      map['unlocked'] = Variable<bool>(unlocked.value);
    }
    if (bestMs.present) {
      map['best_ms'] = Variable<int>(bestMs.value);
    }
    if (bestStars.present) {
      map['best_stars'] = Variable<int>(bestStars.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LevelsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('patternJson: $patternJson, ')
          ..write('goldMs: $goldMs, ')
          ..write('silverMs: $silverMs, ')
          ..write('unlocked: $unlocked, ')
          ..write('bestMs: $bestMs, ')
          ..write('bestStars: $bestStars')
          ..write(')'))
        .toString();
  }
}

class $AttemptsTable extends Attempts
    with TableInfo<$AttemptsTable, AttemptsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _levelIdMeta =
      const VerificationMeta('levelId');
  @override
  late final GeneratedColumn<int> levelId = GeneratedColumn<int>(
      'level_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES levels (id)'));
  static const VerificationMeta _msMeta = const VerificationMeta('ms');
  @override
  late final GeneratedColumn<int> ms = GeneratedColumn<int>(
      'ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _starsMeta = const VerificationMeta('stars');
  @override
  late final GeneratedColumn<int> stars = GeneratedColumn<int>(
      'stars', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [id, levelId, ms, stars, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attempts';
  @override
  VerificationContext validateIntegrity(Insertable<AttemptsData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('level_id')) {
      context.handle(_levelIdMeta,
          levelId.isAcceptableOrUnknown(data['level_id']!, _levelIdMeta));
    } else if (isInserting) {
      context.missing(_levelIdMeta);
    }
    if (data.containsKey('ms')) {
      context.handle(_msMeta, ms.isAcceptableOrUnknown(data['ms']!, _msMeta));
    } else if (isInserting) {
      context.missing(_msMeta);
    }
    if (data.containsKey('stars')) {
      context.handle(
          _starsMeta, stars.isAcceptableOrUnknown(data['stars']!, _starsMeta));
    } else if (isInserting) {
      context.missing(_starsMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttemptsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttemptsData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      levelId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}level_id'])!,
      ms: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ms'])!,
      stars: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}stars'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AttemptsTable createAlias(String alias) {
    return $AttemptsTable(attachedDatabase, alias);
  }
}

class AttemptsData extends DataClass implements Insertable<AttemptsData> {
  final int id;
  final int levelId;
  final int ms;
  final int stars;
  final DateTime createdAt;
  const AttemptsData(
      {required this.id,
      required this.levelId,
      required this.ms,
      required this.stars,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['level_id'] = Variable<int>(levelId);
    map['ms'] = Variable<int>(ms);
    map['stars'] = Variable<int>(stars);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AttemptsCompanion toCompanion(bool nullToAbsent) {
    return AttemptsCompanion(
      id: Value(id),
      levelId: Value(levelId),
      ms: Value(ms),
      stars: Value(stars),
      createdAt: Value(createdAt),
    );
  }

  factory AttemptsData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttemptsData(
      id: serializer.fromJson<int>(json['id']),
      levelId: serializer.fromJson<int>(json['levelId']),
      ms: serializer.fromJson<int>(json['ms']),
      stars: serializer.fromJson<int>(json['stars']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'levelId': serializer.toJson<int>(levelId),
      'ms': serializer.toJson<int>(ms),
      'stars': serializer.toJson<int>(stars),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AttemptsData copyWith(
          {int? id, int? levelId, int? ms, int? stars, DateTime? createdAt}) =>
      AttemptsData(
        id: id ?? this.id,
        levelId: levelId ?? this.levelId,
        ms: ms ?? this.ms,
        stars: stars ?? this.stars,
        createdAt: createdAt ?? this.createdAt,
      );
  AttemptsData copyWithCompanion(AttemptsCompanion data) {
    return AttemptsData(
      id: data.id.present ? data.id.value : this.id,
      levelId: data.levelId.present ? data.levelId.value : this.levelId,
      ms: data.ms.present ? data.ms.value : this.ms,
      stars: data.stars.present ? data.stars.value : this.stars,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttemptsData(')
          ..write('id: $id, ')
          ..write('levelId: $levelId, ')
          ..write('ms: $ms, ')
          ..write('stars: $stars, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, levelId, ms, stars, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttemptsData &&
          other.id == this.id &&
          other.levelId == this.levelId &&
          other.ms == this.ms &&
          other.stars == this.stars &&
          other.createdAt == this.createdAt);
}

class AttemptsCompanion extends UpdateCompanion<AttemptsData> {
  final Value<int> id;
  final Value<int> levelId;
  final Value<int> ms;
  final Value<int> stars;
  final Value<DateTime> createdAt;
  const AttemptsCompanion({
    this.id = const Value.absent(),
    this.levelId = const Value.absent(),
    this.ms = const Value.absent(),
    this.stars = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AttemptsCompanion.insert({
    this.id = const Value.absent(),
    required int levelId,
    required int ms,
    required int stars,
    this.createdAt = const Value.absent(),
  })  : levelId = Value(levelId),
        ms = Value(ms),
        stars = Value(stars);
  static Insertable<AttemptsData> custom({
    Expression<int>? id,
    Expression<int>? levelId,
    Expression<int>? ms,
    Expression<int>? stars,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (levelId != null) 'level_id': levelId,
      if (ms != null) 'ms': ms,
      if (stars != null) 'stars': stars,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AttemptsCompanion copyWith(
      {Value<int>? id,
      Value<int>? levelId,
      Value<int>? ms,
      Value<int>? stars,
      Value<DateTime>? createdAt}) {
    return AttemptsCompanion(
      id: id ?? this.id,
      levelId: levelId ?? this.levelId,
      ms: ms ?? this.ms,
      stars: stars ?? this.stars,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (levelId.present) {
      map['level_id'] = Variable<int>(levelId.value);
    }
    if (ms.present) {
      map['ms'] = Variable<int>(ms.value);
    }
    if (stars.present) {
      map['stars'] = Variable<int>(stars.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttemptsCompanion(')
          ..write('id: $id, ')
          ..write('levelId: $levelId, ')
          ..write('ms: $ms, ')
          ..write('stars: $stars, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingsData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
      'theme', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('system'));
  static const VerificationMeta _languageMeta =
      const VerificationMeta('language');
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
      'language', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en'));
  static const VerificationMeta _musicMutedMeta =
      const VerificationMeta('musicMuted');
  @override
  late final GeneratedColumn<bool> musicMuted = GeneratedColumn<bool>(
      'music_muted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("music_muted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _soundMutedMeta =
      const VerificationMeta('soundMuted');
  @override
  late final GeneratedColumn<bool> soundMuted = GeneratedColumn<bool>(
      'sound_muted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("sound_muted" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, theme, language, musicMuted, soundMuted];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(Insertable<SettingsData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('theme')) {
      context.handle(
          _themeMeta, theme.isAcceptableOrUnknown(data['theme']!, _themeMeta));
    }
    if (data.containsKey('language')) {
      context.handle(_languageMeta,
          language.isAcceptableOrUnknown(data['language']!, _languageMeta));
    }
    if (data.containsKey('music_muted')) {
      context.handle(
          _musicMutedMeta,
          musicMuted.isAcceptableOrUnknown(
              data['music_muted']!, _musicMutedMeta));
    }
    if (data.containsKey('sound_muted')) {
      context.handle(
          _soundMutedMeta,
          soundMuted.isAcceptableOrUnknown(
              data['sound_muted']!, _soundMutedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      theme: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}theme'])!,
      language: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language'])!,
      musicMuted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}music_muted'])!,
      soundMuted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}sound_muted'])!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class SettingsData extends DataClass implements Insertable<SettingsData> {
  final int id;
  final String theme;
  final String language;
  final bool musicMuted;
  final bool soundMuted;
  const SettingsData(
      {required this.id,
      required this.theme,
      required this.language,
      required this.musicMuted,
      required this.soundMuted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theme'] = Variable<String>(theme);
    map['language'] = Variable<String>(language);
    map['music_muted'] = Variable<bool>(musicMuted);
    map['sound_muted'] = Variable<bool>(soundMuted);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      theme: Value(theme),
      language: Value(language),
      musicMuted: Value(musicMuted),
      soundMuted: Value(soundMuted),
    );
  }

  factory SettingsData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsData(
      id: serializer.fromJson<int>(json['id']),
      theme: serializer.fromJson<String>(json['theme']),
      language: serializer.fromJson<String>(json['language']),
      musicMuted: serializer.fromJson<bool>(json['musicMuted']),
      soundMuted: serializer.fromJson<bool>(json['soundMuted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'theme': serializer.toJson<String>(theme),
      'language': serializer.toJson<String>(language),
      'musicMuted': serializer.toJson<bool>(musicMuted),
      'soundMuted': serializer.toJson<bool>(soundMuted),
    };
  }

  SettingsData copyWith(
          {int? id,
          String? theme,
          String? language,
          bool? musicMuted,
          bool? soundMuted}) =>
      SettingsData(
        id: id ?? this.id,
        theme: theme ?? this.theme,
        language: language ?? this.language,
        musicMuted: musicMuted ?? this.musicMuted,
        soundMuted: soundMuted ?? this.soundMuted,
      );
  SettingsData copyWithCompanion(SettingsCompanion data) {
    return SettingsData(
      id: data.id.present ? data.id.value : this.id,
      theme: data.theme.present ? data.theme.value : this.theme,
      language: data.language.present ? data.language.value : this.language,
      musicMuted:
          data.musicMuted.present ? data.musicMuted.value : this.musicMuted,
      soundMuted:
          data.soundMuted.present ? data.soundMuted.value : this.soundMuted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsData(')
          ..write('id: $id, ')
          ..write('theme: $theme, ')
          ..write('language: $language, ')
          ..write('musicMuted: $musicMuted, ')
          ..write('soundMuted: $soundMuted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, theme, language, musicMuted, soundMuted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsData &&
          other.id == this.id &&
          other.theme == this.theme &&
          other.language == this.language &&
          other.musicMuted == this.musicMuted &&
          other.soundMuted == this.soundMuted);
}

class SettingsCompanion extends UpdateCompanion<SettingsData> {
  final Value<int> id;
  final Value<String> theme;
  final Value<String> language;
  final Value<bool> musicMuted;
  final Value<bool> soundMuted;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.theme = const Value.absent(),
    this.language = const Value.absent(),
    this.musicMuted = const Value.absent(),
    this.soundMuted = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    this.theme = const Value.absent(),
    this.language = const Value.absent(),
    this.musicMuted = const Value.absent(),
    this.soundMuted = const Value.absent(),
  });
  static Insertable<SettingsData> custom({
    Expression<int>? id,
    Expression<String>? theme,
    Expression<String>? language,
    Expression<bool>? musicMuted,
    Expression<bool>? soundMuted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (theme != null) 'theme': theme,
      if (language != null) 'language': language,
      if (musicMuted != null) 'music_muted': musicMuted,
      if (soundMuted != null) 'sound_muted': soundMuted,
    });
  }

  SettingsCompanion copyWith(
      {Value<int>? id,
      Value<String>? theme,
      Value<String>? language,
      Value<bool>? musicMuted,
      Value<bool>? soundMuted}) {
    return SettingsCompanion(
      id: id ?? this.id,
      theme: theme ?? this.theme,
      language: language ?? this.language,
      musicMuted: musicMuted ?? this.musicMuted,
      soundMuted: soundMuted ?? this.soundMuted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (musicMuted.present) {
      map['music_muted'] = Variable<bool>(musicMuted.value);
    }
    if (soundMuted.present) {
      map['sound_muted'] = Variable<bool>(soundMuted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('theme: $theme, ')
          ..write('language: $language, ')
          ..write('musicMuted: $musicMuted, ')
          ..write('soundMuted: $soundMuted')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LevelsTable levels = $LevelsTable(this);
  late final $AttemptsTable attempts = $AttemptsTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [levels, attempts, settings];
}

typedef $$LevelsTableCreateCompanionBuilder = LevelsCompanion Function({
  Value<int> id,
  required String name,
  required String patternJson,
  required int goldMs,
  required int silverMs,
  Value<bool> unlocked,
  Value<int?> bestMs,
  Value<int> bestStars,
});
typedef $$LevelsTableUpdateCompanionBuilder = LevelsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> patternJson,
  Value<int> goldMs,
  Value<int> silverMs,
  Value<bool> unlocked,
  Value<int?> bestMs,
  Value<int> bestStars,
});

final class $$LevelsTableReferences
    extends BaseReferences<_$AppDatabase, $LevelsTable, LevelsData> {
  $$LevelsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AttemptsTable, List<AttemptsData>>
      _attemptsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.attempts,
          aliasName: $_aliasNameGenerator(db.levels.id, db.attempts.levelId));

  $$AttemptsTableProcessedTableManager get attemptsRefs {
    final manager = $$AttemptsTableTableManager($_db, $_db.attempts)
        .filter((f) => f.levelId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_attemptsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LevelsTableFilterComposer
    extends Composer<_$AppDatabase, $LevelsTable> {
  $$LevelsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get patternJson => $composableBuilder(
      column: $table.patternJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get goldMs => $composableBuilder(
      column: $table.goldMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get silverMs => $composableBuilder(
      column: $table.silverMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get unlocked => $composableBuilder(
      column: $table.unlocked, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bestMs => $composableBuilder(
      column: $table.bestMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bestStars => $composableBuilder(
      column: $table.bestStars, builder: (column) => ColumnFilters(column));

  Expression<bool> attemptsRefs(
      Expression<bool> Function($$AttemptsTableFilterComposer f) f) {
    final $$AttemptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attempts,
        getReferencedColumn: (t) => t.levelId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttemptsTableFilterComposer(
              $db: $db,
              $table: $db.attempts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LevelsTableOrderingComposer
    extends Composer<_$AppDatabase, $LevelsTable> {
  $$LevelsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get patternJson => $composableBuilder(
      column: $table.patternJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get goldMs => $composableBuilder(
      column: $table.goldMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get silverMs => $composableBuilder(
      column: $table.silverMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get unlocked => $composableBuilder(
      column: $table.unlocked, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get bestMs => $composableBuilder(
      column: $table.bestMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get bestStars => $composableBuilder(
      column: $table.bestStars, builder: (column) => ColumnOrderings(column));
}

class $$LevelsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LevelsTable> {
  $$LevelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get patternJson => $composableBuilder(
      column: $table.patternJson, builder: (column) => column);

  GeneratedColumn<int> get goldMs =>
      $composableBuilder(column: $table.goldMs, builder: (column) => column);

  GeneratedColumn<int> get silverMs =>
      $composableBuilder(column: $table.silverMs, builder: (column) => column);

  GeneratedColumn<bool> get unlocked =>
      $composableBuilder(column: $table.unlocked, builder: (column) => column);

  GeneratedColumn<int> get bestMs =>
      $composableBuilder(column: $table.bestMs, builder: (column) => column);

  GeneratedColumn<int> get bestStars =>
      $composableBuilder(column: $table.bestStars, builder: (column) => column);

  Expression<T> attemptsRefs<T extends Object>(
      Expression<T> Function($$AttemptsTableAnnotationComposer a) f) {
    final $$AttemptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.attempts,
        getReferencedColumn: (t) => t.levelId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttemptsTableAnnotationComposer(
              $db: $db,
              $table: $db.attempts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LevelsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LevelsTable,
    LevelsData,
    $$LevelsTableFilterComposer,
    $$LevelsTableOrderingComposer,
    $$LevelsTableAnnotationComposer,
    $$LevelsTableCreateCompanionBuilder,
    $$LevelsTableUpdateCompanionBuilder,
    (LevelsData, $$LevelsTableReferences),
    LevelsData,
    PrefetchHooks Function({bool attemptsRefs})> {
  $$LevelsTableTableManager(_$AppDatabase db, $LevelsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LevelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LevelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LevelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> patternJson = const Value.absent(),
            Value<int> goldMs = const Value.absent(),
            Value<int> silverMs = const Value.absent(),
            Value<bool> unlocked = const Value.absent(),
            Value<int?> bestMs = const Value.absent(),
            Value<int> bestStars = const Value.absent(),
          }) =>
              LevelsCompanion(
            id: id,
            name: name,
            patternJson: patternJson,
            goldMs: goldMs,
            silverMs: silverMs,
            unlocked: unlocked,
            bestMs: bestMs,
            bestStars: bestStars,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String patternJson,
            required int goldMs,
            required int silverMs,
            Value<bool> unlocked = const Value.absent(),
            Value<int?> bestMs = const Value.absent(),
            Value<int> bestStars = const Value.absent(),
          }) =>
              LevelsCompanion.insert(
            id: id,
            name: name,
            patternJson: patternJson,
            goldMs: goldMs,
            silverMs: silverMs,
            unlocked: unlocked,
            bestMs: bestMs,
            bestStars: bestStars,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$LevelsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({attemptsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (attemptsRefs) db.attempts],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (attemptsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$LevelsTableReferences._attemptsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LevelsTableReferences(db, table, p0).attemptsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.levelId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LevelsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LevelsTable,
    LevelsData,
    $$LevelsTableFilterComposer,
    $$LevelsTableOrderingComposer,
    $$LevelsTableAnnotationComposer,
    $$LevelsTableCreateCompanionBuilder,
    $$LevelsTableUpdateCompanionBuilder,
    (LevelsData, $$LevelsTableReferences),
    LevelsData,
    PrefetchHooks Function({bool attemptsRefs})>;
typedef $$AttemptsTableCreateCompanionBuilder = AttemptsCompanion Function({
  Value<int> id,
  required int levelId,
  required int ms,
  required int stars,
  Value<DateTime> createdAt,
});
typedef $$AttemptsTableUpdateCompanionBuilder = AttemptsCompanion Function({
  Value<int> id,
  Value<int> levelId,
  Value<int> ms,
  Value<int> stars,
  Value<DateTime> createdAt,
});

final class $$AttemptsTableReferences
    extends BaseReferences<_$AppDatabase, $AttemptsTable, AttemptsData> {
  $$AttemptsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LevelsTable _levelIdTable(_$AppDatabase db) => db.levels
      .createAlias($_aliasNameGenerator(db.attempts.levelId, db.levels.id));

  $$LevelsTableProcessedTableManager get levelId {
    final manager = $$LevelsTableTableManager($_db, $_db.levels)
        .filter((f) => f.id($_item.levelId));
    final item = $_typedResult.readTableOrNull(_levelIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $AttemptsTable> {
  $$AttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ms => $composableBuilder(
      column: $table.ms, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get stars => $composableBuilder(
      column: $table.stars, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$LevelsTableFilterComposer get levelId {
    final $$LevelsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.levelId,
        referencedTable: $db.levels,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LevelsTableFilterComposer(
              $db: $db,
              $table: $db.levels,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttemptsTable> {
  $$AttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ms => $composableBuilder(
      column: $table.ms, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get stars => $composableBuilder(
      column: $table.stars, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$LevelsTableOrderingComposer get levelId {
    final $$LevelsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.levelId,
        referencedTable: $db.levels,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LevelsTableOrderingComposer(
              $db: $db,
              $table: $db.levels,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttemptsTable> {
  $$AttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get ms =>
      $composableBuilder(column: $table.ms, builder: (column) => column);

  GeneratedColumn<int> get stars =>
      $composableBuilder(column: $table.stars, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$LevelsTableAnnotationComposer get levelId {
    final $$LevelsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.levelId,
        referencedTable: $db.levels,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LevelsTableAnnotationComposer(
              $db: $db,
              $table: $db.levels,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttemptsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AttemptsTable,
    AttemptsData,
    $$AttemptsTableFilterComposer,
    $$AttemptsTableOrderingComposer,
    $$AttemptsTableAnnotationComposer,
    $$AttemptsTableCreateCompanionBuilder,
    $$AttemptsTableUpdateCompanionBuilder,
    (AttemptsData, $$AttemptsTableReferences),
    AttemptsData,
    PrefetchHooks Function({bool levelId})> {
  $$AttemptsTableTableManager(_$AppDatabase db, $AttemptsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> levelId = const Value.absent(),
            Value<int> ms = const Value.absent(),
            Value<int> stars = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              AttemptsCompanion(
            id: id,
            levelId: levelId,
            ms: ms,
            stars: stars,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int levelId,
            required int ms,
            required int stars,
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              AttemptsCompanion.insert(
            id: id,
            levelId: levelId,
            ms: ms,
            stars: stars,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$AttemptsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({levelId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (levelId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.levelId,
                    referencedTable:
                        $$AttemptsTableReferences._levelIdTable(db),
                    referencedColumn:
                        $$AttemptsTableReferences._levelIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AttemptsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AttemptsTable,
    AttemptsData,
    $$AttemptsTableFilterComposer,
    $$AttemptsTableOrderingComposer,
    $$AttemptsTableAnnotationComposer,
    $$AttemptsTableCreateCompanionBuilder,
    $$AttemptsTableUpdateCompanionBuilder,
    (AttemptsData, $$AttemptsTableReferences),
    AttemptsData,
    PrefetchHooks Function({bool levelId})>;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<String> theme,
  Value<String> language,
  Value<bool> musicMuted,
  Value<bool> soundMuted,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<String> theme,
  Value<String> language,
  Value<bool> musicMuted,
  Value<bool> soundMuted,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get theme => $composableBuilder(
      column: $table.theme, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get musicMuted => $composableBuilder(
      column: $table.musicMuted, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get soundMuted => $composableBuilder(
      column: $table.soundMuted, builder: (column) => ColumnFilters(column));
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get theme => $composableBuilder(
      column: $table.theme, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get musicMuted => $composableBuilder(
      column: $table.musicMuted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get soundMuted => $composableBuilder(
      column: $table.soundMuted, builder: (column) => ColumnOrderings(column));
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<bool> get musicMuted => $composableBuilder(
      column: $table.musicMuted, builder: (column) => column);

  GeneratedColumn<bool> get soundMuted => $composableBuilder(
      column: $table.soundMuted, builder: (column) => column);
}

class $$SettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SettingsTable,
    SettingsData,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (SettingsData, BaseReferences<_$AppDatabase, $SettingsTable, SettingsData>),
    SettingsData,
    PrefetchHooks Function()> {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> theme = const Value.absent(),
            Value<String> language = const Value.absent(),
            Value<bool> musicMuted = const Value.absent(),
            Value<bool> soundMuted = const Value.absent(),
          }) =>
              SettingsCompanion(
            id: id,
            theme: theme,
            language: language,
            musicMuted: musicMuted,
            soundMuted: soundMuted,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> theme = const Value.absent(),
            Value<String> language = const Value.absent(),
            Value<bool> musicMuted = const Value.absent(),
            Value<bool> soundMuted = const Value.absent(),
          }) =>
              SettingsCompanion.insert(
            id: id,
            theme: theme,
            language: language,
            musicMuted: musicMuted,
            soundMuted: soundMuted,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SettingsTable,
    SettingsData,
    $$SettingsTableFilterComposer,
    $$SettingsTableOrderingComposer,
    $$SettingsTableAnnotationComposer,
    $$SettingsTableCreateCompanionBuilder,
    $$SettingsTableUpdateCompanionBuilder,
    (SettingsData, BaseReferences<_$AppDatabase, $SettingsTable, SettingsData>),
    SettingsData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LevelsTableTableManager get levels =>
      $$LevelsTableTableManager(_db, _db.levels);
  $$AttemptsTableTableManager get attempts =>
      $$AttemptsTableTableManager(_db, _db.attempts);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}

import 'package:drift/drift.dart';

@DataClassName('LevelsData')
class Levels extends Table {
  IntColumn get id => integer().named('id')();
  TextColumn get name => text()();
  TextColumn get patternJson => text()();
  IntColumn get goldMs => integer()();
  IntColumn get silverMs => integer()();
  BoolColumn get unlocked => boolean().withDefault(const Constant(false))();
  IntColumn get bestMs => integer().nullable()();
  IntColumn get bestStars => integer().withDefault(const Constant(0))();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AttemptsData')
class Attempts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get levelId => integer().references(Levels, #id)();
  IntColumn get ms => integer()();
  IntColumn get stars => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('SettingsData')
class Settings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get theme => text().withDefault(const Constant('system'))();
  TextColumn get language => text().withDefault(const Constant('en'))();
  BoolColumn get musicMuted => boolean().withDefault(const Constant(false))();
  BoolColumn get soundMuted => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}
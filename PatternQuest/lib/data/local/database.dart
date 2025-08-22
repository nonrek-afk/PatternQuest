import 'dart:io';
import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables.dart';
import '../levels_loader.dart';

part 'database.g.dart';

@DriftDatabase(tables: [Levels, Attempts, Settings])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 1;

  static Future<AppDatabase> create() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'app.db'));
    final db = NativeDatabase.createInBackground(file);
    return AppDatabase(db);
  }

  Future<void> seedFromAssetIfEmpty() async {
    final count = await (select(levels)).get().then((rows) => rows.length);
    if (count > 0) return;

    final manifest = await loadLevelsManifest();

    for (final m in manifest) {
      final pattern = materializePatternIfMissing(m);
      await into(levels).insert(
        LevelsCompanion.insert(
          id: Value(m['id'] as int),
          name: m['name'] as String,
          patternJson: jsonEncode(pattern),
          goldMs: m['goldMs'] as int,
          silverMs: m['silverMs'] as int,
          unlocked: Value((m['id'] as int) == 1),
          bestMs: const Value.absent(),
          bestStars: const Value(0),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  Future<void> resetProgress() async {
    await delete(attempts).go();
    await (update(levels)).write(
      const LevelsCompanion(
        unlocked: Value(false),
        bestMs: Value(null),
        bestStars: Value(0),
      ),
    );
    await (update(levels)..where((tbl) => tbl.id.equals(1))).write(
      const LevelsCompanion(unlocked: Value(true)),
    );
  }

  Future<bool> hasAnyLevel() async {
    final q = await select(levels).get();
    return q.isNotEmpty;
  }

  Future<void> insertLevel({
    required int id,
    required String name,
    required String patternJson,
    required int goldMs,
    required int silverMs,
    required bool unlocked,
  }) async {
    await into(levels).insertOnConflictUpdate(
      LevelsCompanion(
        id: Value(id),
        name: Value(name),
        patternJson: Value(patternJson),
        goldMs: Value(goldMs),
        silverMs: Value(silverMs),
        unlocked: Value(unlocked),
      ),
    );
  }

  Future<void> ensureSettingsRow() async {
    final s = await select(settings).getSingleOrNull();
    if (s == null) {
      await into(settings).insert(const SettingsCompanion());
    }
  }

  Future<SettingsData> readSettings() async {
    return await select(settings).getSingle();
  }

  Future<void> updateTheme(String theme) async {
    await (update(settings)..where((t) => t.id.equals(1)))
        .write(SettingsCompanion(theme: Value(theme)));
  }

  Future<void> updateLanguage(String code) async {
    await (update(settings)..where((t) => t.id.equals(1)))
        .write(SettingsCompanion(language: Value(code)));
  }

  Future<void> updateMusicMuted(bool v) async {
    await (update(settings)..where((t) => t.id.equals(1)))
        .write(SettingsCompanion(musicMuted: Value(v)));
  }

  Future<void> updateSoundMuted(bool v) async {
    await (update(settings)..where((t) => t.id.equals(1)))
        .write(SettingsCompanion(soundMuted: Value(v)));
  }

  Future<List<LevelsData>> getAllLevels() async {
    return await (select(levels)..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
  }

  Future<LevelsData> getLevel(int id) async {
    return await (select(levels)..where((t) => t.id.equals(id))).getSingle();
  }

  Future<void> backfillMissingLevels() async {
    final manifest = await loadLevelsManifest();
    for (final m in manifest) {
      final id = m['id'] as int;
      final existed = await (select(levels)..where((t) => t.id.equals(id))).getSingleOrNull();
      if (existed != null) continue;
      final pattern = materializePatternIfMissing(m);
      await into(levels).insert(
        LevelsCompanion.insert(
          id: Value(id),
          name: m['name'] as String,
          patternJson: jsonEncode(pattern),
          goldMs: m['goldMs'] as int,
          silverMs: m['silverMs'] as int,
          unlocked: Value(id == 1),
          bestMs: const Value.absent(),
          bestStars: const Value(0),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  Future<void> saveAttempt(int levelId, int ms, int stars) async {
    await into(attempts).insert(
      AttemptsCompanion(levelId: Value(levelId), ms: Value(ms), stars: Value(stars)),
    );

    final current = await getLevel(levelId);
    final bestMs = current.bestMs == null
        ? ms
        : (ms < current.bestMs! ? ms : current.bestMs!);
    final bestStars = current.bestStars < stars ? stars : current.bestStars;

    await (update(levels)..where((t) => t.id.equals(levelId)))
        .write(LevelsCompanion(bestMs: Value(bestMs), bestStars: Value(bestStars)));

    if (stars > 0) {
      final nextId = levelId + 1;
      final next = await (select(levels)..where((t) => t.id.equals(nextId))).getSingleOrNull();
      if (next != null && !next.unlocked) {
        await (update(levels)..where((t) => t.id.equals(nextId)))
            .write(const LevelsCompanion(unlocked: Value(true)));
      }
    }
  }
}

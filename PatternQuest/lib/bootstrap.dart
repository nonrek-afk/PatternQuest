import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app_providers.dart';
import 'data/local/database.dart';

Future<ProviderContainer> bootstrap() async {
  final db = await AppDatabase.create();
  final container = ProviderContainer(overrides: [databaseProvider.overrideWithValue(db)]);
  await db.seedFromAssetIfEmpty();
  await db.backfillMissingLevels();
  await db.ensureSettingsRow();
  return container;
}

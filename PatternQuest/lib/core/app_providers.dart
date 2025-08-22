import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/local/database.dart';
import 'audio_controller.dart';

final databaseProvider = Provider<AppDatabase>((ref) => throw UnimplementedError());

final themeModeProvider = StateNotifierProvider<ThemeController, ThemeMode>((ref) {
  final db = ref.watch(databaseProvider);
  return ThemeController(db);
});

final localeProvider = StateNotifierProvider<LocaleController, Locale>((ref) {
  final db = ref.watch(databaseProvider);
  return LocaleController(db);
});

final audioHubProvider = ChangeNotifierProvider<AudioController>((ref) {
  final hub = AudioController();
  hub.init(autoplay: true);
  ref.onDispose(() => hub.disposePlayers());
  return hub;
});

class ThemeController extends StateNotifier<ThemeMode> {
  final AppDatabase db;
  ThemeController(this.db) : super(ThemeMode.system) {
    _load();
  }
  Future<void> _load() async {
    final s = await db.readSettings();
    state = s.theme == 'dark' ? ThemeMode.dark : s.theme == 'light' ? ThemeMode.light : ThemeMode.system;
  }
  Future<void> toggle() async {
    final next = state == ThemeMode.dark ? 'light' : 'dark';
    await db.updateTheme(next);
    state = next == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }
}

class LocaleController extends StateNotifier<Locale> {
  final AppDatabase db;
  LocaleController(this.db) : super(const Locale('en')) {
    _load();
  }
  Future<void> _load() async {
    final s = await db.readSettings();
    state = s.language == 'pl' ? const Locale('pl') : const Locale('en');
  }
  Future<void> setLang(String code) async {
    await db.updateLanguage(code);
    state = Locale(code);
  }
}

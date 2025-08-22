import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app_providers.dart';
import 'core/theme.dart';
import 'features/splash/splash_screen.dart';
import 'features/home/home_screen.dart';
import 'features/levels/levels_screen.dart';
import 'features/game/game_screen.dart';
import 'l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppRoot extends ConsumerWidget {
  const AppRoot({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pattern Runner',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: const [Locale('en'), Locale('pl')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate
      ],
      initialRoute: SplashScreen.route,
      routes: {
        SplashScreen.route: (_) => const SplashScreen(),
        HomeScreen.route: (_) => const HomeScreen(),
        LevelsScreen.route: (_) => const LevelsScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == GameScreen.route) {
          final id = settings.arguments is int ? settings.arguments as int : 1;
          return MaterialPageRoute(
            builder: (_) => GameScreen(levelId: id, heroTag: 'level-$id'),
            settings: settings,
          );
        }
        return null;
      },
    );
  }
}

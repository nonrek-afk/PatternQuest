import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/app_providers.dart';
import '../../data/local/database.dart';
import '../../l10n/app_localizations.dart';
import '../levels/levels_screen.dart';
import '../game/game_screen.dart';
import '../game/minimap_painter.dart';
import '../../models/rectangle_data.dart';
import '../../widgets/quick_settings_popover.dart';
import '../../utils/pattern_utils.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static const route = '/home';
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late PageController _page;
  int _index = 0;
  final LayerLink _gearLink = LayerLink();
  OverlayEntry? _menu;
  bool _didInitPage = false;
  int? _initialLevelIdArg;
  bool _recenterOnReturn = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final a = ModalRoute.of(context)?.settings.arguments;
    if (a is int) {
      _initialLevelIdArg = a;
    }
  }

  @override
  void initState() {
    super.initState();
    _page = PageController(viewportFraction: 0.85);
  }

  @override
  void dispose() {
    _menu?.remove();
    _page.dispose();
    super.dispose();
  }

  void _dismissMenus() {
    _menu?.remove();
    _menu = null;
  }

  void _toggleMenu() {
    if (_menu != null) {
      _dismissMenus();
      return;
    }
    _menu = OverlayEntry(builder: (context) {
      return Stack(
        children: [
          Positioned.fill(child: GestureDetector(onTap: _dismissMenus)),
          QuickSettingsPopover(link: _gearLink),
        ],
      );
    });
    Overlay.of(context).insert(_menu!);
  }

  

  int _activeIndex(List<LevelsData> levels, {int? preferId}) {
    if (preferId != null) {
      final i = levels.indexWhere((e) => e.id == preferId);
      if (i >= 0) return i;
    }
    for (int i = 0; i < levels.length; i++) {
      final e = levels[i];
      if (e.unlocked && e.bestMs == null) return i;
    }
    for (int i = levels.length - 1; i >= 0; i--) {
      if (levels[i].unlocked) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(databaseProvider);
    final t = AppLocalizations.of(context)!;
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system && MediaQuery.platformBrightnessOf(context) == Brightness.dark);

    final patternBg = isDark ? Colors.black.withOpacity(0.25) : Colors.black.withOpacity(0.05);
    final chipBg = isDark ? Colors.black.withOpacity(0.35) : Colors.black.withOpacity(0.08);
    final allLevelsColor = isDark ? Theme.of(context).colorScheme.onSurface : const Color(0xFF2D3B52);

    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<List<LevelsData>>(
          future: db.getAllLevels(),
          builder: (context, snap) {
            if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final levels = snap.data!;
            if (!_didInitPage && levels.isNotEmpty) {
              _didInitPage = true;
              Future.microtask(() {
                final to = _activeIndex(levels, preferId: _initialLevelIdArg);
                _page.jumpToPage(to);
                if (mounted) setState(() => _index = to);
              });
            } else if (_recenterOnReturn && levels.isNotEmpty) {
              _recenterOnReturn = false;
              Future.microtask(() {
                final to = _activeIndex(levels);
                _page.animateToPage(to, duration: const Duration(milliseconds: 200), curve: Curves.easeOut);
                if (mounted) setState(() => _index = to);
              });
            }

            _index = _index.clamp(0, levels.length - 1);
            final current = levels[_index];
            final ghostColor = isDark ? const Color(0xFF7A6A60).withOpacity(.55) : const Color(0xFF8E8176).withOpacity(.55);
            final doneColor = const Color(0xFFF59E0B);

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 12, 0),
                  child: Row(
                    children: [
                      const SizedBox(width: 48),
                      Expanded(
                        child: Align(
                          alignment: const Alignment(0.15, 0),
                          child: SvgPicture.asset('assets/svg/game_title.svg', height: 64),
                        ),
                      ),
                      CompositedTransformTarget(
                        link: _gearLink,
                        child: SizedBox(
                          width: 48,
                          height: 48,
                          child: IconButton(icon: const Icon(Icons.settings), onPressed: _toggleMenu),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.center,
                          child: Text('${t.level} ${current.id}', style: Theme.of(context).textTheme.titleLarge),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 24),
                    child: TextButton.icon(
                      onPressed: () => Navigator.pushNamed(context, LevelsScreen.route),
                      icon: const Icon(Icons.grid_view),
                      label: Text(t.allLevels),
                      style: TextButton.styleFrom(foregroundColor: allLevelsColor),
                    ),
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: _page,
                        itemCount: levels.length,
                        onPageChanged: (i) => setState(() => _index = i),
                        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                        itemBuilder: (context, i) {
                          final l = levels[i];
                          final unlocked = l.unlocked;
                          final patternGrey = buildRectanglesFromPatternJson(l.patternJson, ghostColor);
                          final completed = l.bestMs != null ? buildRectanglesFromPatternJson(l.patternJson, doneColor) : <RectangleData>[];
                          return RepaintBoundary(
                            child: AnimatedScale(
                              duration: const Duration(milliseconds: 180),
                              curve: Curves.easeOut,
                              scale: i == _index ? 1 : 0.96,
                              child: GestureDetector(
                                onTap: unlocked
                                    ? () async {
                                  _dismissMenus();
                                  ref.read(audioHubProvider).playClick();
                                  _recenterOnReturn = true;
                                  await Navigator.push(
                                    context,
                                    PageRouteBuilder(
                                      transitionDuration: const Duration(milliseconds: 320),
                                      reverseTransitionDuration: const Duration(milliseconds: 320),
                                      pageBuilder: (_, __, ___) => GameScreen(levelId: l.id, heroTag: 'level-${l.id}'),
                                    ),
                                  );
                                  if (!mounted) return;
                                  setState(() {});
                                }
                                    : null,
                                child: Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                                  decoration: BoxDecoration(color: patternBg, borderRadius: BorderRadius.circular(16)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: AspectRatio(
                                        aspectRatio: 2,
                                        child: Stack(
                                          children: [
                                            Positioned.fill(
                                              child: CustomPaint(
                                                painter: MinimapPainter(
                                                  pattern: patternGrey,
                                                  current: completed,
                                                  completedCount: completed.length,
                                                ),
                                              ),
                                            ),
                                            if (!unlocked)
                                              Positioned.fill(
                                                child: Stack(
                                                  fit: StackFit.expand,
                                                  children: [
                                                    ImageFiltered(
                                                      imageFilter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
                                                      child: Container(color: Colors.black12),
                                                    ),
                                                    Align(
                                                      alignment: Alignment.center,
                                                      child: Container(
                                                        decoration: const BoxDecoration(color: Colors.black38, shape: BoxShape.circle),
                                                        padding: const EdgeInsets.all(8),
                                                        child: const Icon(Icons.lock, size: 56, color: Colors.white),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            Positioned(
                                              left: 0,
                                              right: 0,
                                              top: 6,
                                              child: Center(
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                  decoration: BoxDecoration(color: chipBg, borderRadius: BorderRadius.circular(10)),
                                                  child: Text(
                                                    l.name,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            if (l.bestMs != null)
                                              Positioned(
                                                left: 10,
                                                right: 10,
                                                bottom: 8,
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                      decoration: BoxDecoration(color: chipBg, borderRadius: BorderRadius.circular(10)),
                                                      child: Text('${t.bestTime}: ${_fmtMs(l.bestMs!)}',
                                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white)),
                                                    ),
                                                    const Spacer(),
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                      decoration: BoxDecoration(color: chipBg, borderRadius: BorderRadius.circular(10)),
                                                      child: Text('${t.stars}: ${"★" * l.bestStars}${"☆" * (3 - l.bestStars)}',
                                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white)),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      if (_index > 0)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(onPressed: () => _page.previousPage(duration: const Duration(milliseconds: 180), curve: Curves.easeOut), icon: const Icon(Icons.arrow_back_ios)),
                        ),
                      if (_index < levels.length - 1)
                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(onPressed: () => _page.nextPage(duration: const Duration(milliseconds: 180), curve: Curves.easeOut), icon: const Icon(Icons.arrow_forward_ios)),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.85,
                  child: SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                      onPressed: () async {
                        if (current.unlocked) {
                          _dismissMenus();
                          ref.read(audioHubProvider).playClick();
                          _recenterOnReturn = true;
                          await Navigator.push(
                            context,
                            PageRouteBuilder(
                              transitionDuration: const Duration(milliseconds: 320),
                              reverseTransitionDuration: const Duration(milliseconds: 320),
                              pageBuilder: (_, __, ___) => GameScreen(levelId: current.id, heroTag: 'level-${current.id}'),
                            ),
                          );
                          if (!mounted) return;
                          setState(() {});
                        } else {
                          final firstUnfinished = levels.indexWhere((e) => e.unlocked && e.bestMs == null);
                          final idx = firstUnfinished >= 0 ? firstUnfinished : levels.lastIndexWhere((e) => e.unlocked);
                          final target = idx >= 0 ? idx : 0;
                          Navigator.pushNamed(context, LevelsScreen.route, arguments: target);
                        }
                      },
                      child: const Text('Play', style: TextStyle(fontSize: 20)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }
}

String _fmtMs(int ms) {
  final s = (ms / 1000).toStringAsFixed(2);
  return '${s}s';
}
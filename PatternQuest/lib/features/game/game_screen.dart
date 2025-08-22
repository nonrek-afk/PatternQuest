import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_providers.dart';
import '../../data/local/database.dart';
import '../../l10n/app_localizations.dart';
import '../../models/rectangle_data.dart';
import 'game_controller.dart';
import 'minimap_painter.dart';
import 'rectangle_painter.dart';

class GameScreen extends ConsumerStatefulWidget {
  static const route = '/game';
  final int levelId;
  final String heroTag;
  const GameScreen({super.key, required this.levelId, required this.heroTag});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  GameController? ctrl;
  Timer? timer;
  List<RectangleData> patternRects = [];
  bool _sheetOpen = false;

  final LayerLink _gearLink = LayerLink();
  OverlayEntry? _menu;

  @override
  void dispose() {
    timer?.cancel();
    _menu?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final db = ref.watch(databaseProvider);
    final hub = ref.watch(audioHubProvider);

    return FutureBuilder<LevelsData>(
      future: db.getLevel(widget.levelId),
      builder: (context, snap) {
        if (!snap.hasData) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final level = snap.data!;
        final pattern = (json.decode(level.patternJson) as List).map((e) => Map<String, dynamic>.from(e)).toList();

        patternRects = _patternToRects(pattern);

        ctrl ??= GameController(db: db, levelId: level.id, pattern: patternRects);

        timer ??= Timer.periodic(const Duration(milliseconds: 30), (_) async {
          ctrl!.tick();
          if (mounted) setState(() {});
          final s = ctrl!.state;
          if (!_sheetOpen && s.winSheet) {
            _sheetOpen = true;
            await _showWin(context, level, s.elapsedMs, s.lastStars);
            ctrl!.ackWinShown();
            _sheetOpen = false;
          }
          if (!_sheetOpen && s.failSheet) {
            _sheetOpen = true;
            await _showFail(context);
            ctrl!.ackFailShown();
            _sheetOpen = false;
          }
        });

        final s = ctrl!.state;
        final options = ctrl!.currentOptions();

        return Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 9,
                  top: 0,
                  height: 56,
                  child: Row(
                    children: [
                      IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
                      Expanded(
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surface.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('${t.time}: ${_fmtMs(s.elapsedMs)}', style: Theme.of(context).textTheme.titleMedium),
                          ),
                        ),
                      ),
                      CompositedTransformTarget(
                        link: _gearLink,
                        child: IconButton(
                          onPressed: _toggleMenu,
                          icon: const Icon(Icons.settings),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned.fill(
                  top: 56,
                  bottom: 92,
                  child: CustomPaint(
                    painter: RectanglePainter(
                      s.rectangles,
                      collisionPoint: s.collisionPoint,
                      showStartCircle: true,
                      camera: s.cameraPos,
                    ),
                    child: Container(),
                  ),
                ),
                Positioned(
                  left: 12,
                  top: 64,
                  width: 120,
                  height: 120,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: CustomPaint(
                        painter: MinimapPainter(
                          pattern: patternRects,
                          current: s.rectangles,
                          completedCount: s.stepIndex,
                        ),
                        child: Container(),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 12,
                  top: 64,
                  child: Row(
                    children: List.generate(
                      s.maxLives,
                          (i) => Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: i < s.lives ? const Color(0xFFF59E0B) : Colors.grey.shade500,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 16,
                  child: Row(
                    children: [
                      Expanded(child: _OptionButton(index: 0, options: options, enabled: s.stepIndex < patternRects.length, onPick: () => _pick(hub, 0))),
                      const SizedBox(width: 12),
                      Expanded(child: _OptionButton(index: 1, options: options, enabled: s.stepIndex < patternRects.length, onPick: () => _pick(hub, 1))),
                      const SizedBox(width: 12),
                      Expanded(child: _OptionButton(index: 2, options: options, enabled: s.stepIndex < patternRects.length, onPick: () => _pick(hub, 2))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  void _toggleMenu() {
    if (_menu != null) {
      _menu!.remove();
      _menu = null;
      return;
    }
    _menu = OverlayEntry(builder: (context) {
      return Stack(
        children: [
          Positioned.fill(child: GestureDetector(onTap: _toggleMenu)),
          CompositedTransformFollower(
            link: _gearLink,
            offset: const Offset(0, 40),
            child: Material(
              color: Colors.transparent,
              child: Consumer(
                builder: (context, ref, _) {
                  final hub = ref.watch(audioHubProvider);
                  return Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface.withOpacity(.97),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Theme.of(context).colorScheme.outline.withOpacity(.2)),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                          icon: const Icon(Icons.home),
                        ),
                        IconButton(
                          onPressed: () => ctrl!.restartFull(),
                          icon: const Icon(Icons.restart_alt),
                        ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            IconButton(
                              onPressed: () => ref.read(audioHubProvider).toggleMusic(),
                              icon: const Icon(Icons.music_note),
                            ),
                            if (hub.musicMuted)
                              Transform.rotate(angle: .8, child: Container(width: 24, height: 2.6, color: Colors.red)),
                          ],
                        ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            IconButton(
                              onPressed: () => ref.read(audioHubProvider).toggleSound(),
                              icon: const Icon(Icons.volume_up),
                            ),
                            if (hub.soundMuted)
                              Transform.rotate(angle: .8, child: Container(width: 24, height: 2.6, color: Colors.red)),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      );
    });
    Overlay.of(context).insert(_menu!);
  }

  void _pick(dynamic hub, int idx) {
    final beforeLives = ctrl!.state.lives;
    ctrl!.chooseIndex(idx);
    if (ctrl!.state.lives < beforeLives) {
      hub.playWrong();
    } else {
      hub.playClick();
    }
    setState(() {});
  }

  List<RectangleData> _patternToRects(List<Map<String, dynamic>> pattern) {
    final out = <RectangleData>[];
    Offset pos = const Offset(0, 0);
    for (final step in pattern) {
      final angleDeg = (step['angle'] as num).toDouble();
      final length = (step['length'] as num).toDouble();
      final angle = angleDeg * math.pi / 180.0;
      out.add(RectangleData(position: pos, angle: angle, length: length, color: Colors.grey));
      pos = Offset(pos.dx + math.cos(angle) * length, pos.dy + math.sin(angle) * length);
    }
    return out;
  }

  List<RectangleData> _patternRed() {
    return patternRects
        .map((r) => RectangleData(position: r.position, angle: r.angle, length: r.length, color: Colors.red))
        .toList();
  }

  String _fmtMs(int ms) => (ms / 1000).toStringAsFixed(2) + 's';

  Future<void> _showWin(BuildContext context, LevelsData level, int elapsed, int stars) async {
    final t = AppLocalizations.of(context)!;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(t.levelComplete, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text('${t.level} ${level.id}: ${level.name}'),
                const SizedBox(height: 12),
                SizedBox(
                  height: 160,
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: CustomPaint(
                        painter: MinimapPainter(pattern: const [], current: ctrl!.state.rectangles, completedCount: ctrl!.state.pattern.length),
                        child: Container(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: Text('${t.time}: ${_fmtMs(elapsed)}', textAlign: TextAlign.left)),
                    Expanded(child: Text('${t.stars}: ${"★" * stars}${"☆" * (3 - stars)}', textAlign: TextAlign.right)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                        child: Text(t.backToMenu),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.tonal(
                        onPressed: () {
                          Navigator.pop(context);
                          ctrl!.restartFull();
                        },
                        child: Text(t.restart),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        onPressed: () async {
                          Navigator.pop(context);
                          final next = await ref.read(databaseProvider).getLevel(level.id + 1).catchError((_) => null);
                          if (!mounted) return;
                          if (next == null) {
                            Navigator.pop(context);
                            return;
                          }
                          Navigator.pushReplacementNamed(context, GameScreen.route, arguments: next.id);
                        },
                        child: Text(t.goNext),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showFail(BuildContext context) async {
    final t = AppLocalizations.of(context)!;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(t.levelFailed, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 160,
                      child: Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: CustomPaint(
                            painter: MinimapPainter(
                              pattern: const [],
                              current: _patternRed(),
                              completedCount: patternRects.length,
                            ),
                            child: Container(),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pop(context);
                            },
                            child: Text(t.backToMenu),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: () {
                              Navigator.pop(context);
                              ctrl!.restartFull();
                            },
                            child: Text(t.restart),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Row(
                    children: List.generate(
                      3,
                          (i) => Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade500,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OptionButton extends StatelessWidget {
  final int index;
  final List<int> options;
  final bool enabled;
  final VoidCallback onPick;
  const _OptionButton({super.key, required this.index, required this.options, required this.enabled, required this.onPick});

  @override
  Widget build(BuildContext context) {
    final has = options.length > index;
    return ElevatedButton(
      onPressed: enabled && has ? onPick : null,
      child: Text(has ? options[index].toString() : '-'),
    );
  }
}

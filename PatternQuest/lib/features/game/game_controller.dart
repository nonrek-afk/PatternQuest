import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/rectangle_data.dart';
import '../../data/local/database.dart';

class TurnOptions {
  final List<int> options;
  final int correctIndex;
  const TurnOptions({required this.options, required this.correctIndex});
}

class RunState {
  final List<RectangleData> rectangles;
  final List<RectangleData> pattern;
  final bool running;
  final int elapsedMs;
  final int stepIndex;
  final List<TurnOptions> choices;
  final Offset cameraPos;
  final Offset cameraTarget;
  final Offset? collisionPoint;
  final int lives;
  final int maxLives;
  final bool winSheet;
  final bool failSheet;
  final int lastStars;

  const RunState({
    required this.rectangles,
    required this.pattern,
    required this.running,
    required this.elapsedMs,
    required this.stepIndex,
    required this.choices,
    required this.cameraPos,
    required this.cameraTarget,
    required this.collisionPoint,
    required this.lives,
    required this.maxLives,
    required this.winSheet,
    required this.failSheet,
    required this.lastStars,
  });

  RunState copyWith({
    List<RectangleData>? rectangles,
    List<RectangleData>? pattern,
    bool? running,
    int? elapsedMs,
    int? stepIndex,
    List<TurnOptions>? choices,
    Offset? cameraPos,
    Offset? cameraTarget,
    Offset? collisionPoint = const _SentinelOffset(),
    int? lives,
    int? maxLives,
    bool? winSheet,
    bool? failSheet,
    int? lastStars,
  }) {
    return RunState(
      rectangles: rectangles ?? this.rectangles,
      pattern: pattern ?? this.pattern,
      running: running ?? this.running,
      elapsedMs: elapsedMs ?? this.elapsedMs,
      stepIndex: stepIndex ?? this.stepIndex,
      choices: choices ?? this.choices,
      cameraPos: cameraPos ?? this.cameraPos,
      cameraTarget: cameraTarget ?? this.cameraTarget,
      collisionPoint: identical(collisionPoint, const _SentinelOffset()) ? this.collisionPoint : collisionPoint,
      lives: lives ?? this.lives,
      maxLives: maxLives ?? this.maxLives,
      winSheet: winSheet ?? this.winSheet,
      failSheet: failSheet ?? this.failSheet,
      lastStars: lastStars ?? this.lastStars,
    );
  }
}

class _SentinelOffset extends Offset {
  const _SentinelOffset() : super(0, 0);
}

final gameControllerProvider = StateNotifierProvider.autoDispose
    .family<GameController, RunState, (AppDatabase, int, List<RectangleData>)>(
        (ref, args) {
  final (db, levelId, pattern) = args;
  return GameController(db: db, levelId: levelId, pattern: pattern);
});

class GameController extends StateNotifier<RunState> {
  final AppDatabase db;
  final int levelId;
  late DateTime _start;
  bool _busy = false;

  GameController({
    required this.db,
    required this.levelId,
    required List<RectangleData> pattern,
  }) : super(
          RunState(
            rectangles: const [],
            pattern: pattern,
            running: false,
            elapsedMs: 0,
            stepIndex: 0,
            choices: const [],
            cameraPos: Offset.zero,
            cameraTarget: Offset.zero,
            collisionPoint: null,
            lives: 3,
            maxLives: 3,
            winSheet: false,
            failSheet: false,
            lastStars: 0,
          ),
        ) {
    final ch = _makeDeterministicChoices(levelId, pattern.length);
    state = state.copyWith(choices: ch);
    _startRun(resetTimer: true);
  }

  void _startRun({required bool resetTimer}) {
    state = state.copyWith(
      rectangles: const [],
      running: true,
      stepIndex: 0,
      cameraPos: Offset.zero,
      cameraTarget: Offset.zero,
      collisionPoint: null,
    );
    if (resetTimer) {
      _start = DateTime.now();
      state = state.copyWith(elapsedMs: 0);
    }
  }

  void tick() {
    if (!state.running) {
      return;
    }
    final ms = DateTime.now().difference(_start).inMilliseconds;
    final lerp = 0.18;
    final cam = Offset(
      state.cameraPos.dx + (state.cameraTarget.dx - state.cameraPos.dx) * lerp,
      state.cameraPos.dy + (state.cameraTarget.dy - state.cameraPos.dy) * lerp,
    );
    state = state.copyWith(elapsedMs: ms, cameraPos: cam);
  }

  List<int> currentOptions() {
    if (state.stepIndex >= state.choices.length) return const [];
    return state.choices[state.stepIndex].options;
  }

  List<int> correctNumbersAllSteps() {
    return state.choices.map((c) => c.options[c.correctIndex]).toList();
  }

  Future<void> chooseIndex(int optionIndex) async {
    if (!state.running || _busy) return;
    _busy = true;
    try {
      if (state.stepIndex >= state.pattern.length) return;

      final choice = state.choices[state.stepIndex];
      final correctIdx = choice.correctIndex;
      final chosen = choice.options[optionIndex];
      final correct = choice.options[correctIdx];

      final nextSeg = state.pattern[state.stepIndex];
      final lastEnd = state.rectangles.isEmpty
          ? const Offset(0, 0)
          : _advance(state.rectangles.last.position, state.rectangles.last.angle, state.rectangles.last.length);

      final isCorrect = optionIndex == correctIdx;

      if (!isCorrect) {
        final sameParity = (chosen % 2) == (correct % 2);
        final wrongAngle = sameParity ? nextSeg.angle : (nextSeg.angle + math.pi);
        final scale = chosen == 0 ? 0.4 : (chosen / correct);
        final clampedScale = scale.clamp(0.4, 1.6);
        final wrongLength = (nextSeg.length * clampedScale).toDouble();

        final wrongRect = RectangleData(
          position: lastEnd,
          angle: wrongAngle,
          length: wrongLength,
          color: Colors.red,
        );

        final list = List<RectangleData>.from(state.rectangles)..add(wrongRect);
        final left = state.lives - 1;
        state = state.copyWith(
          rectangles: list,
          running: false,
          collisionPoint: _midOfRect(wrongRect),
          cameraTarget: _advance(lastEnd, wrongRect.angle, wrongRect.length),
          lives: left,
        );

        await Future.delayed(const Duration(milliseconds: 850));

        if (left <= 0) {
          state = state.copyWith(lives: 0, failSheet: true, running: false);
          return;
        }

        state = state.copyWith(
          rectangles: const [],
          stepIndex: 0,
          running: true,
          collisionPoint: null,
        );
        return;
      }

      final okRect = RectangleData(
        position: lastEnd,
        angle: nextSeg.angle,
        length: nextSeg.length,
        color: Colors.orange,
      );
      final list = List<RectangleData>.from(state.rectangles)..add(okRect);
      final newEnd = _advance(lastEnd, okRect.angle, okRect.length);
      final nextStep = state.stepIndex + 1;

      if (nextStep >= state.pattern.length) {
        final finishMs = DateTime.now().difference(_start).inMilliseconds;
        state = state.copyWith(
          rectangles: list,
          cameraTarget: newEnd,
          stepIndex: nextStep,
          running: false,
          collisionPoint: null,
          elapsedMs: finishMs,
        );
        final stars = await _finishWin();
        state = state.copyWith(winSheet: true, lastStars: stars);
        return;
      }

      state = state.copyWith(rectangles: list, cameraTarget: newEnd, stepIndex: nextStep, collisionPoint: null);
    } finally {
      _busy = false;
    }
  }

  Future<int> _finishWin() async {
    final ms = state.elapsedMs;
    final level = await db.getLevel(levelId);
    final gold = level.goldMs;
    final silver = level.silverMs;
    final stars = (ms <= gold) ? 3 : ((ms <= silver) ? 2 : 1);
    await db.saveAttempt(levelId, ms, stars);
    return stars;
  }

  Future<void> restartFull() async {
    state = state.copyWith(lives: state.maxLives, winSheet: false, failSheet: false, lastStars: 0);
    _startRun(resetTimer: true);
  }

  void ackWinShown() {
    state = state.copyWith(winSheet: false, lives: state.maxLives);
  }

  void ackFailShown() {
    state = state.copyWith(failSheet: false);
    _startRun(resetTimer: true);
  }

  Offset _advance(Offset p, double angle, double length) {
    return Offset(p.dx + math.cos(angle) * length, p.dy + math.sin(angle) * length);
  }

  Offset _midOfRect(RectangleData r) {
    final end = _advance(r.position, r.angle, r.length);
    return Offset((r.position.dx + end.dx) / 2, (r.position.dy + end.dy) / 2);
  }

  List<TurnOptions> _makeDeterministicChoices(int levelId, int steps) {
    final out = <TurnOptions>[];
    for (var i = 0; i < steps; i++) {
      final seed = levelId * 1000 + i * 37 + 13;
      final r = math.Random(seed);
      final correctIndex = r.nextInt(3);
      final set = <int>{(i % 2 == 0) ? 2 : 3};
      while (set.length < 3) {
        set.add(1 + r.nextInt(19));
      }
      final list = set.toList();
      if (correctIndex != 0) {
        final tmp = list[0];
        list[0] = list[correctIndex];
        list[correctIndex] = tmp;
      }
      out.add(TurnOptions(options: list, correctIndex: correctIndex));
    }
    return out;
  }
}

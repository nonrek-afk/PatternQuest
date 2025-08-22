import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/app_providers.dart';
import '../../data/local/database.dart';
import '../../l10n/app_localizations.dart';
import '../home/home_screen.dart';
import '../../models/rectangle_data.dart';
import '../../utils/pattern_utils.dart';

class LevelsScreen extends ConsumerWidget {
  static const route = '/levels';
  const LevelsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(t.allLevels)),
      body: FutureBuilder<List<LevelsData>>(
        future: db.getAllLevels(),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final levels = snap.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.15,
            ),
            itemCount: levels.length,
            itemBuilder: (context, i) {
              final l = levels[i];
              final locked = !l.unlocked;
              final stars = '${"★" * l.bestStars}${"☆" * (3 - l.bestStars)}';
              return InkWell(
                onTap: () async {
                  if (locked) {
                    _showLockedPreview(context, l);
                  } else {
                    ref.read(audioHubProvider).playClick();
                    Navigator.pushNamed(context, HomeScreen.route, arguments: l.id);
                  }
                },
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Text('${t.level} ${l.id}', style: Theme.of(context).textTheme.titleMedium),
                          const Spacer(),
                          Icon(locked ? Icons.lock : Icons.lock_open),
                        ]),
                        const SizedBox(height: 6),
                        Text(l.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodyLarge),
                        const Spacer(),
                        Text('${t.stars}: $stars', maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text('${t.bestTime}: ${l.bestMs == null ? '-' : _fmtMs(l.bestMs!)}', maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

String _fmtMs(int ms) => '${(ms / 1000).toStringAsFixed(2)}s';



void _showLockedPreview(BuildContext context, LevelsData l) {
  final pattern = buildRectanglesFromPatternJson(l.patternJson, Colors.grey.withOpacity(.7));
  showDialog(
    context: context,
    builder: (_) {
      return Dialog(
        insetPadding: const EdgeInsets.all(24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: AspectRatio(
          aspectRatio: 1,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Positioned.fill(child: CustomPaint(painter: _PatternPreviewPainter(pattern))),
                Center(child: Icon(Icons.lock, size: 72)),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Text(l.name, maxLines: 1, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _PatternPreviewPainter extends CustomPainter {
  final List<RectangleData> pattern;
  _PatternPreviewPainter(this.pattern);

  @override
  void paint(Canvas canvas, Size size) {
    final pts = <Offset>[const Offset(0, 0)];
    var pos = const Offset(0, 0);
    for (final s in pattern) {
      final end = Offset(pos.dx + math.cos(s.angle) * s.length, pos.dy + math.sin(s.angle) * s.length);
      pts.add(end);
      pos = end;
    }
    double minX = 0, maxX = 0, minY = 0, maxY = 0;
    for (final p in pts) {
      if (p.dx < minX) minX = p.dx;
      if (p.dx > maxX) maxX = p.dx;
      if (p.dy < minY) minY = p.dy;
      if (p.dy > maxY) maxY = p.dy;
    }
    final w = (maxX - minX).abs();
    final h = (maxY - minY).abs();
    final pad = 16.0;
    final sx = (size.width - pad * 2) / (w == 0 ? 1 : w);
    final sy = (size.height - pad * 2) / (h == 0 ? 1 : h);
    final s = math.min(sx, sy);
    final cx = (minX + maxX) / 2;
    final cy = (minY + maxY) / 2;
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(s);
    canvas.translate(-cx, -cy);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 / s
      ..color = Colors.grey.shade800;
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (int i = 1; i < pts.length; i++) {
      path.lineTo(pts[i].dx, pts[i].dy);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _PatternPreviewPainter oldDelegate) {
    return oldDelegate.pattern != pattern;
  }
}
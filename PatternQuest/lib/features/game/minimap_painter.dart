import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../models/rectangle_data.dart';

class MinimapPainter extends CustomPainter {
  final List<RectangleData> pattern;
  final List<RectangleData> current;
  final int completedCount;

  MinimapPainter({
    required this.pattern,
    required this.current,
    required this.completedCount,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final all = pattern.isEmpty ? current : (pattern + current);
    if (all.isEmpty) return;

    final bounds = _computeBounds(all);
    final scaleX = size.width / bounds.width;
    final scaleY = size.height / bounds.height;
    final scale = scaleX < scaleY ? scaleX : scaleY;

    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(scale);
    canvas.translate(-bounds.center.dx, -bounds.center.dy);

    final ghost = Paint()..color = Colors.grey.withOpacity(0.35);

    for (int i = completedCount; i < pattern.length; i++) {
      final r = pattern[i];
      canvas.save();
      canvas.translate(r.position.dx, r.position.dy);
      canvas.rotate(r.angle);
      canvas.drawRect(Rect.fromLTWH(0, -6, r.length, 12), ghost);
      canvas.restore();
    }

    for (final r in current) {
      final live = Paint()..color = r.color;
      canvas.save();
      canvas.translate(r.position.dx, r.position.dy);
      canvas.rotate(r.angle);
      canvas.drawRect(Rect.fromLTWH(0, -5, r.length, 10), live);
      canvas.restore();
    }
  }

  Rect _computeBounds(List<RectangleData> rects) {
    double minX = 1e9, minY = 1e9, maxX = -1e9, maxY = -1e9;
    for (final r in rects) {
      final p1 = _rot(Offset(0, -10), r.angle) + r.position;
      final p2 = _rot(Offset(r.length, -10), r.angle) + r.position;
      final p3 = _rot(Offset(r.length, 10), r.angle) + r.position;
      final p4 = _rot(Offset(0, 10), r.angle) + r.position;
      for (final p in [p1, p2, p3, p4]) {
        if (p.dx < minX) minX = p.dx;
        if (p.dy < minY) minY = p.dy;
        if (p.dx > maxX) maxX = p.dx;
        if (p.dy > maxY) maxY = p.dy;
      }
    }
    final rect = Rect.fromLTRB(minX, minY, maxX, maxY);
    return rect.inflate(20);
  }

  Offset _rot(Offset o, double a) {
    return Offset(o.dx * math.cos(a) - o.dy * math.sin(a), o.dx * math.sin(a) + o.dy * math.cos(a));
  }

  @override
  bool shouldRepaint(covariant MinimapPainter oldDelegate) {
    return oldDelegate.pattern != pattern ||
        oldDelegate.current != current ||
        oldDelegate.completedCount != completedCount;
  }
}

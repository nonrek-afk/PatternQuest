import 'package:flutter/material.dart';
import '../../models/rectangle_data.dart';

class RectanglePainter extends CustomPainter {
  final List<RectangleData> rectangles;
  final Offset? collisionPoint;
  final bool showStartCircle;
  final Offset camera;

  RectanglePainter(
      this.rectangles, {
        this.collisionPoint,
        this.showStartCircle = false,
        this.camera = Offset.zero,
      });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    canvas.save();
    canvas.translate(center.dx - camera.dx, center.dy - camera.dy);

    for (final rectangle in rectangles) {
      final paint = Paint()..color = rectangle.color..style = PaintingStyle.fill;
      canvas.save();
      canvas.translate(rectangle.position.dx, rectangle.position.dy);
      canvas.rotate(rectangle.angle);
      canvas.drawRect(Rect.fromLTWH(0, -10, rectangle.length, 20), paint);
      canvas.restore();
    }

    if (collisionPoint != null) {
      final crossPaint = Paint()..color = Colors.black..strokeWidth = 4..style = PaintingStyle.stroke;
      const crossSize = 18.0;
      final cp = collisionPoint!;
      canvas.drawLine(Offset(cp.dx - crossSize, cp.dy - crossSize), Offset(cp.dx + crossSize, cp.dy + crossSize), crossPaint);
      canvas.drawLine(Offset(cp.dx - crossSize, cp.dy + crossSize), Offset(cp.dx + crossSize, cp.dy - crossSize), crossPaint);
    }

    canvas.restore();

    if (showStartCircle) {
      final blackCirclePaint = Paint()..color = Colors.black..style = PaintingStyle.fill;
      canvas.drawCircle(center, 6, blackCirclePaint);
    }
  }

  @override
  bool shouldRepaint(RectanglePainter oldDelegate) {
    return oldDelegate.rectangles != rectangles ||
        oldDelegate.collisionPoint != collisionPoint ||
        oldDelegate.showStartCircle != showStartCircle ||
        oldDelegate.camera != camera;
  }
}

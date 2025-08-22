// Shared helpers for building rectangles from serialized pattern steps.
import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../models/rectangle_data.dart';

/// Build a list of [RectangleData] from JSON-encoded steps.
/// Each step is a map with keys: 'angle' (deg) and 'length' (double).
List<RectangleData> buildRectanglesFromPatternJson(String patternJson, Color color) {
  final raw = json.decode(patternJson) as List;
  final steps = raw.map((e) => Map<String, dynamic>.from(e)).toList();
  final out = <RectangleData>[];
  Offset pos = const Offset(0, 0);

  for (final s in steps) {
    final angle = (s['angle'] as num).toDouble() * math.pi / 180.0;
    final length = (s['length'] as num).toDouble();
    out.add(RectangleData(position: pos, angle: angle, length: length, color: color));
    pos = Offset(pos.dx + math.cos(angle) * length, pos.dy + math.sin(angle) * length);
  }
  return out;
}

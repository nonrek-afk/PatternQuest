import 'package:flutter/material.dart';

class RectangleData {
  final Offset position;
  final double angle;
  final double length;
  final Color color;
  RectangleData({required this.position, required this.angle, required this.length, required this.color});

  RectangleData copyWith({Offset? position, double? angle, double? length, Color? color}) {
    return RectangleData(position: position ?? this.position, angle: angle ?? this.angle, length: length ?? this.length, color: color ?? this.color);
  }
}
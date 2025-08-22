import 'package:flutter/material.dart';

ThemeData buildLightTheme() {
  return ThemeData(
      colorSchemeSeed: const Color(0xFF7C3AED),
      brightness: Brightness.light,
      useMaterial3: true
  );
}

ThemeData buildDarkTheme() {
  return ThemeData(
      colorSchemeSeed: const Color(0xFF06B6D4),
      brightness: Brightness.dark,
      useMaterial3: true
  );
}
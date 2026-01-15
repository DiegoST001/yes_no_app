import 'package:flutter/material.dart';

const Color _customColor = Color(0xFF123456);

const List<Color> _customThemes = [
  _customColor,
  Colors.black,
  Colors.blue,
  Colors.red,
  Colors.green,
  Colors.orange,
  Colors.purple,
];

class AppTheme {
  final int selectedTheme;
  final Brightness? brightness;
  AppTheme({this.selectedTheme = 0, this.brightness})
    : assert(
        selectedTheme >= 0 && selectedTheme < _customThemes.length,
        'Selected theme index is out of range. It must be between 0 and ${_customThemes.length - 1}.',
      );

  ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _customThemes[selectedTheme],
      brightness: brightness ?? Brightness.dark,
    );
  }

  static List<Color> get availableSeeds => List.unmodifiable(_customThemes);

  static String seedName(Color c) {
    final hex = c.value.toRadixString(16).padLeft(8, '0').toUpperCase();
    return '#${hex.substring(2)}';
  }
}

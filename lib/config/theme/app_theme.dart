import 'package:flutter/material.dart';

const Color _customColor = Color.fromARGB(255, 141, 233, 198);
const List<Color> _colorThemes = [
  _customColor,
  Color(0xff6750a4),
  Color(0xff625b71),
  Color(0xff7d5260),
  Color(0xff9b4d3e),
  Color(0xffac2b37),
  Color(0xffd9381e),
  Color(0xfff15b2a),
  Color(0xffff7c00),
  Color(0xffffb300),
  Color(0xffffd600),
  Color(0xfffff200),
  Color(0xfff5f5f5),
];

class AppTheme {
  final int selectedColor;
  final bool isDarkMode;

  AppTheme({
    required this.selectedColor,
    this.isDarkMode = false,
    }): assert(selectedColor >= 0 && selectedColor < _colorThemes.length, 
    'selectedColor must be between 0 and ${_colorThemes.length - 1}');

  ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[selectedColor],
      brightness: isDarkMode ? Brightness.dark : Brightness.light,
    );
  }
}


import 'package:flutter/material.dart';
const Color  _customcolor = Color.fromARGB(255, 240, 62, 225);

const List<Color> _colorThemes = [
  _customcolor,
  Colors.blue,
  Colors.teal,
  Colors.yellow,
  Colors.orange,
  Colors.green

];

class AppTheme {
  
  final int selectedColor;

  AppTheme({ this.selectedColor = 0})
  :assert(selectedColor >=0 && selectedColor < _colorThemes.length, 'el color solo tiene un limite de 6 colores');


ThemeData theme(){
  return ThemeData(
    brightness: Brightness.light,
    colorSchemeSeed: _colorThemes[selectedColor]
  );
}
}
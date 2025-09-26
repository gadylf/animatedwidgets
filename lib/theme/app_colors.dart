import 'package:flutter/material.dart';

extension CustomColors on ColorScheme {
  Color get appBlue =>
      brightness == Brightness.light ? Colors.lightBlueAccent : Colors.blue;
  Color get appRed =>
      brightness == Brightness.light ? Colors.redAccent : Colors.red;
  Color get appBlack =>
      brightness == Brightness.light ? Colors.black : Colors.white;
  Color get appYellow =>
      brightness == Brightness.light ? Colors.yellowAccent : Colors.yellow;
  Color get appOrange =>
      brightness == Brightness.light ? Color(0xFFF17922) : Color(0xFFF17922);
}

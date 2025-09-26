// Définir le thème clair
import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.blue,
  colorScheme: ColorScheme.light(
    primary: Colors.blue,
    secondary: Colors.blueAccent,
    // Autres couleurs
  ),
  // Autres propriétés de style
);

// Définir le thème sombre
final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Colors.indigo,
  colorScheme: ColorScheme.dark(
    primary: Colors.indigo,
    secondary: Colors.indigoAccent,
    // Autres couleurs
  ),
  // Autres propriétés de style
);

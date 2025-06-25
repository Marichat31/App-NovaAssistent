import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      primary: Color(0xFF00a684),
      seedColor: Color(0xFF00a684),
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF00a684),
      foregroundColor: Colors.white,
    ),
    cardColor: Colors.lightBlue[50],
    scaffoldBackgroundColor: Colors.white,
    listTileTheme: ListTileThemeData(
      tileColor: Colors.white,
      iconColor: Color(0xFF00a684),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color.fromARGB(255, 45, 148, 127),
      primary: Color.fromARGB(255, 45, 148, 127),
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
    ),
    cardColor: Colors.grey[900],
    scaffoldBackgroundColor: Colors.black,
    listTileTheme: ListTileThemeData(
      tileColor: Colors.grey[850],
      iconColor: Colors.white,
    ),
  );
}

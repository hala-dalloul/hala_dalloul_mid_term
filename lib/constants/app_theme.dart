import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData light_theme = ThemeData.light().copyWith(
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 1,
    ),
    colorScheme: ColorScheme.light(surface: Color.fromARGB(255, 29, 140, 4)),
  );
}

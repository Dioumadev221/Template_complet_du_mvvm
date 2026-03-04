import 'package:flutter/material.dart';

class ThemePerso {
  static ThemeData modeClaire = ThemeData(
    colorScheme:  ColorScheme.fromSeed(seedColor: Colors.pink,
        brightness: Brightness.light
    ),
    useMaterial3: true,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.pink,
      foregroundColor: Colors.white,
      centerTitle: true,
    )
  );
  static ThemeData modeSombre= ThemeData(
      colorScheme:  ColorScheme.fromSeed(seedColor: Colors.pink,
          brightness: Brightness.light
      ),
      useMaterial3: true,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        centerTitle: true,
      )
  );
}
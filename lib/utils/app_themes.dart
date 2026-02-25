import 'package:flutter/material.dart';

class AppThemes {
  //Light Theme
  static final light = ThemeData(
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(
        color: Colors.black,
      ), // IconThemeData
    ), // AppBarTheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFFF5722),
      primary: const Color(0xFFFF5722),
      brightness: Brightness.light,
      surface: Colors.white,
    ), // ColorScheme.fromSeed
    cardColor: Colors.white,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFFFF5722),
      unselectedItemColor: Colors.grey,
    ), // BottomNavigationBarThemeData
  ); // ThemeData

//Dark Theme
  static final dark = ThemeData(
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      elevation: 0,
      iconTheme: IconThemeData(
        color: Colors.white,
      ), // IconThemeData
    ), // AppBarTheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFFF5722),
      primary: const Color(0xFFFF5722),
      brightness: Brightness.dark,
      surface: Colors.black,
    ), // ColorScheme.fromSeed
    cardColor: Colors.black,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.black,
      selectedItemColor: Color(0xFFFF5722),
      unselectedItemColor: Colors.grey,
    ), // BottomNavigationBarThemeData
  );

}

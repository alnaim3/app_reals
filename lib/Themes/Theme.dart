import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.grey[900],
    cardColor: Colors.grey[200],
    textTheme: const TextTheme(
      displayLarge: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w900, // أثقل من bold
          color: Colors.white,
          fontFamily: "font"),
      displayMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          fontFamily: "font"),
      displaySmall: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          fontFamily: "Cairo-VariableFont"),
      headlineMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w900,
          color: Colors.grey,

          fontFamily: "font"),
    ),
    buttonTheme: const ButtonThemeData(
      disabledColor: Colors.grey,
    ),
  );

  // Dark Theme
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.white,
    cardColor: Colors.grey[900],
    textTheme: const TextTheme(
      displayLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w900,
          color: Colors.black,
          fontFamily: "font"),
      displayMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          fontFamily: "font"),
      displaySmall: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w900,
          color: Colors.black,
          fontFamily: "Cairo-VariableFontt"),
      headlineMedium: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          fontFamily: "font"),
    ),
    buttonTheme: const ButtonThemeData(
      buttonColor: Colors.blue,
      disabledColor: Colors.grey,
    ),
  );
}

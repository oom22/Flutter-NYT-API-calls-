import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  primaryColor: Colors.white,
  scaffoldBackgroundColor: Colors.white,

  textTheme: const TextTheme(bodyLarge: TextStyle(color: Colors.black)),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF01565D),
    foregroundColor: Colors.black,
  ),
);

ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    primaryColor: Colors.black,
    scaffoldBackgroundColor: Colors.black,
    textTheme: const TextTheme(bodyLarge: TextStyle(color: Colors.white)),
    inputDecorationTheme:InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey[900],
        hintStyle: TextStyle(color: Colors.grey[400]),
        labelStyle: TextStyle(color: Colors.grey[300]),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey[700]!),
          borderRadius: BorderRadius.circular(12),))
);
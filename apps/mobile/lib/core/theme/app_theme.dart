import 'package:flutter/material.dart';

class AppTheme {
  static const navy = Color(0xFF102B50);
  static const blue = Color(0xFF2F80ED);
  static const surface = Color(0xFF172D49);
  static const background = Color(0xFF09182B);

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          primary: blue,
          secondary: Color(0xFF55C6B2),
          surface: surface,
        ),
        cardTheme: CardThemeData(
          color: surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: const BorderSide(color: Color(0xFF29415F)),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
        ),
      );
}

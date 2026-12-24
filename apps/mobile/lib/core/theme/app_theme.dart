import 'package:flutter/material.dart';

class AppTheme {
  static const navy = Color(0xFF172B45);
  static const blue = Color(0xFF2F80ED);
  static const surface = Color(0xFFFFFFFF);
  static const background = Color(0xFFF6F8FB);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.light(
          primary: blue,
          secondary: Color(0xFF20A7A0),
          surface: surface,
          onSurface: navy,
        ),
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: navy,
          displayColor: navy,
        ),
        cardTheme: CardThemeData(
          color: surface,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE6EBF2)),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: navy,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: blue.withValues(alpha: .12),
          elevation: 0,
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: navy),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: Colors.white,
          side: const BorderSide(color: Color(0xFFE1E7EF)),
          labelStyle: const TextStyle(color: navy),
        ),
      );
}

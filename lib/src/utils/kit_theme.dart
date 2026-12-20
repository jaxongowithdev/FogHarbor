// KelpCrate - Kelp harbor theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color kelp = Color(0xFF1B4D3E);
  static const Color foam = Color(0xFFE7F3EC);
  static const Color tide = Color(0xFFC4A46A);
  static const Color paper = Color(0xFFF4F7F2);
  static const Color ink = Color(0xFF163028);
  static const Color line = Color(0xFFC9D9CE);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: kelp,
        onPrimary: foam,
        secondary: tide,
        onSecondary: kelp,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: foam,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: kelp,
        foregroundColor: foam,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: foam,
        ),
        iconTheme: IconThemeData(color: foam),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: kelp,
        foregroundColor: foam,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kelp,
          foregroundColor: foam,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: line),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF0E241C);
    const card = Color(0xFF1B4D3E);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Georgia',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFE7F3EC),
        onPrimary: Color(0xFF0E241C),
        secondary: Color(0xFFC4A46A),
        onSecondary: Color(0xFF0E241C),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFE7F3EC),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFE7F3EC),
        titleTextStyle: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFE7F3EC),
        ),
      ),
    );
  }
}

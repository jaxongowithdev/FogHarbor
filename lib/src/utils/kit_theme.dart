// FogHarbor - Fog lantern theme
import 'package:flutter/material.dart';

class KitTheme {
  static const Color navy = Color(0xFF1C2A3A);
  static const Color fog = Color(0xFFE6EBF0);
  static const Color amber = Color(0xFFD4A054);
  static const Color paper = Color(0xFFF3F5F8);
  static const Color ink = Color(0xFF1A2430);
  static const Color line = Color(0xFFC9D2DC);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      fontFamily: 'Palatino',
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: navy,
        onPrimary: fog,
        secondary: amber,
        onSecondary: navy,
        error: Color(0xFF9B2226),
        onError: Colors.white,
        surface: fog,
        onSurface: ink,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: navy,
        foregroundColor: fog,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: 'Palatino',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: fog,
        ),
        iconTheme: IconThemeData(color: fog),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(4)),
          side: BorderSide(color: line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: line, space: 1),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: amber,
        foregroundColor: navy,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: fog,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: line),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: navy,
        indicatorColor: amber,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'Palatino',
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? amber : fog,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? navy : fog);
        }),
      ),
    );
  }

  static ThemeData get darkTheme {
    const night = Color(0xFF101820);
    const card = Color(0xFF1C2A3A);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: night,
      fontFamily: 'Palatino',
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFFE6EBF0),
        onPrimary: Color(0xFF101820),
        secondary: Color(0xFFD4A054),
        onSecondary: Color(0xFF101820),
        error: Color(0xFFFFB4AB),
        onError: Color(0xFF690005),
        surface: card,
        onSurface: Color(0xFFE6EBF0),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: night,
        foregroundColor: Color(0xFFE6EBF0),
        titleTextStyle: TextStyle(
          fontFamily: 'Palatino',
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFE6EBF0),
        ),
      ),
    );
  }
}

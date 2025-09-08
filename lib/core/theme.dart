// lib/core/theme.dart
import 'package:flutter/material.dart';

ThemeData buildTheme() {
  const baseFont = 16.0; // 4의 배수 기준
  final colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF111111),
    brightness: Brightness.light,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: const Color(0xFFF9F9F9),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: baseFont * 3.0,
        height: 1.2,
        fontWeight: FontWeight.w700,
      ), // 48
      headlineMedium: TextStyle(
        fontSize: baseFont * 2.0,
        height: 1.25,
        fontWeight: FontWeight.w700,
      ), // 32
      titleLarge: TextStyle(
        fontSize: baseFont * 1.5,
        height: 1.3,
        fontWeight: FontWeight.w700,
      ), // 24
      titleMedium: TextStyle(
        fontSize: baseFont * 1.25,
        height: 1.35,
        fontWeight: FontWeight.w600,
      ), // 20
      bodyLarge: TextStyle(
        fontSize: baseFont * 1.0,
        height: 1.5,
        fontWeight: FontWeight.w500,
      ), // 16
      bodyMedium: TextStyle(fontSize: baseFont * 0.875, height: 1.45), // 14
      labelLarge: TextStyle(
        fontSize: baseFont * 0.875,
        fontWeight: FontWeight.w600,
      ), // 14
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
  );
}

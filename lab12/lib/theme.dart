import 'package:flutter/material.dart';

/// Narxoz Journal look: white paper, black ink, red accents.
const journalRed = Color(0xFFC8102E);
const journalBlack = Color(0xFF141414);

ThemeData journalTheme() {
  const square = RoundedRectangleBorder(borderRadius: BorderRadius.zero);
  const buttonText = TextStyle(
    fontFamily: 'PTSerif',
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  return ThemeData(
    useMaterial3: true,
    fontFamily: 'PTSerif',
    colorScheme: const ColorScheme.light(
      primary: journalRed,
      onPrimary: Colors.white,
      secondary: journalBlack,
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: journalBlack,
      error: journalRed,
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: journalBlack,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'PTSerif',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: journalBlack,
      ),
      shape: Border(bottom: BorderSide(color: journalRed, width: 3)),
    ),
    cardTheme: const CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
        side: BorderSide(color: journalBlack),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: journalRed,
        foregroundColor: Colors.white,
        textStyle: buttonText,
        shape: square,
        minimumSize: const Size(64, 46),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: journalBlack,
        side: const BorderSide(color: journalBlack, width: 1.5),
        textStyle: buttonText,
        shape: square,
        minimumSize: const Size(64, 46),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.zero),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: journalBlack),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.zero,
        borderSide: BorderSide(color: journalRed, width: 2),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: journalBlack,
      contentTextStyle: TextStyle(fontFamily: 'PTSerif', color: Colors.white),
    ),
  );
}

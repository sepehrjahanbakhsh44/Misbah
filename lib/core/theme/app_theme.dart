import 'package:flutter/material.dart';

abstract final class MisbahColors {
  static const midnight = Color(0xFF111D29);
  static const midnightSoft = Color(0xFF1B2A38);
  static const gold = Color(0xFFC5A56A);
  static const goldLight = Color(0xFFE1C995);
  static const ivory = Color(0xFFF5F1E8);
  static const paper = Color(0xFFFFFDFA);
  static const ink = Color(0xFF26332F);
  static const muted = Color(0xFF7B827C);
  static const line = Color(0xFFE8E2D6);
}

abstract final class MisbahTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: MisbahColors.midnight,
      brightness: Brightness.light,
      primary: MisbahColors.midnight,
      secondary: MisbahColors.gold,
      surface: MisbahColors.paper,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: MisbahColors.ivory,
      fontFamily: 'sans-serif',
      appBarTheme: const AppBarTheme(
        backgroundColor: MisbahColors.ivory,
        foregroundColor: MisbahColors.ink,
        elevation: 0,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: MisbahColors.ink,
          fontSize: 26,
          fontWeight: FontWeight.w700,
          height: 1.5,
        ),
        titleLarge: TextStyle(
          color: MisbahColors.ink,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          color: MisbahColors.muted,
          fontSize: 14,
          height: 1.8,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: MisbahColors.paper,
        indicatorColor: MisbahColors.gold.withOpacity(0.18),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 11,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: MisbahColors.gold,
      brightness: Brightness.dark,
      primary: MisbahColors.goldLight,
      secondary: MisbahColors.gold,
      surface: MisbahColors.midnight,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: MisbahColors.midnight,
      fontFamily: 'sans-serif',
      appBarTheme: const AppBarTheme(
        backgroundColor: MisbahColors.midnight,
        foregroundColor: MisbahColors.ivory,
        elevation: 0,
      ),
    );
  }
}

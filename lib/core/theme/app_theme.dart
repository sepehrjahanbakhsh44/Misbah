import 'package:flutter/material.dart';
abstract final class MisbahColors {
  static const emerald = Color(0xFF173D35);
  static const emeraldDeep = Color(0xFF102D27);
  static const emeraldSoft = Color(0xFF315C4B);
  static const gold = Color(0xFFB99A60);
  static const goldLight = Color(0xFFE1C995);
  static const ivory = Color(0xFFF6F2E9);
  static const paper = Color(0xFFFFFDFA);
  static const ink = Color(0xFF26332F);
  static const muted = Color(0xFF7B827C);
  static const line = Color(0xFFE8E2D6);
}
abstract final class MisbahTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(seedColor: MisbahColors.emerald,
      brightness: Brightness.light, primary: MisbahColors.emerald,
      secondary: MisbahColors.gold, surface: MisbahColors.paper);
    return ThemeData(
      useMaterial3: true, colorScheme: scheme,
      scaffoldBackgroundColor: MisbahColors.ivory, fontFamily: 'Vazirmatn',
      appBarTheme: const AppBarTheme(backgroundColor: MisbahColors.ivory,
        foregroundColor: MisbahColors.ink, elevation: 0),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: MisbahColors.paper,
        indicatorColor: MisbahColors.gold.withOpacity(.20)),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
        backgroundColor: MisbahColors.emerald, foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)))),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(color: MisbahColors.ink, fontSize: 25,
          fontWeight: FontWeight.w800, height: 1.5),
        titleLarge: TextStyle(color: MisbahColors.ink, fontSize: 19,
          fontWeight: FontWeight.w700, height: 1.5),
        titleMedium: TextStyle(color: MisbahColors.ink, fontSize: 15,
          fontWeight: FontWeight.w700, height: 1.6),
        bodyLarge: TextStyle(color: MisbahColors.ink, fontSize: 16, height: 2),
        bodyMedium: TextStyle(color: MisbahColors.muted, fontSize: 13, height: 1.9),
      ),
      dividerColor: MisbahColors.line,
    );
  }
  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(seedColor: MisbahColors.gold,
      brightness: Brightness.dark, primary: MisbahColors.goldLight,
      secondary: MisbahColors.gold, surface: MisbahColors.emeraldDeep);
    return ThemeData(useMaterial3: true, colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFF101B18),
      fontFamily: 'Vazirmatn',
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF101B18),
        foregroundColor: MisbahColors.ivory, elevation: 0),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: MisbahColors.emeraldDeep,
        indicatorColor: Color(0x55315C4B)));
  }
}
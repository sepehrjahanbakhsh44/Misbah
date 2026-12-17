import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/theme/app_theme.dart';
import 'features/home/presentation/home_page.dart';

class MisbahApp extends StatelessWidget {
  const MisbahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مصباح',
      debugShowCheckedModeBanner: false,
      theme: MisbahTheme.light,
      darkTheme: MisbahTheme.dark,
      themeMode: ThemeMode.system,
      locale: const Locale('fa'),
      supportedLocales: const [Locale('fa'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
      home: const HomePage(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/home/presentation/home_page.dart';
import 'features/library/presentation/library_page.dart';
import 'features/reader/presentation/text_reader_page.dart';
import 'features/bookmarks/presentation/bookmarks_page.dart';

class MisbahApp extends StatelessWidget {
  const MisbahApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'مصباح', debugShowCheckedModeBanner: false,
    theme: MisbahTheme.light, darkTheme: MisbahTheme.dark,
    themeMode: ThemeMode.system, locale: const Locale('fa'),
    supportedLocales: const [Locale('fa'), Locale('en')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    builder: (context, child) => Directionality(
      textDirection: TextDirection.rtl, child: child ?? const SizedBox.shrink()),
    home: const _MainShell(),
  );
}
class _MainShell extends StatefulWidget {
  const _MainShell();
  @override
  State<_MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<_MainShell> {
  int _index = 0;
  void _goStudy() => setState(() => _index = 2);
  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: _index, children: [
      HomePage(onContinue: _goStudy),
      LibraryPage(onOpenBook: _goStudy),
      const TextReaderPage(),
      const BookmarksPage(),
    ]),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _index,
      onDestinationSelected: (value) => setState(() => _index = value),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'خانه'),
        NavigationDestination(icon: Icon(Icons.library_books_outlined), selectedIcon: Icon(Icons.library_books_rounded), label: 'کتابخانه'),
        NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book_rounded), label: 'مطالعه'),
        NavigationDestination(icon: Icon(Icons.bookmark_border_rounded), selectedIcon: Icon(Icons.bookmark_rounded), label: 'نشانک‌ها'),
      ],
    ),
  );
}
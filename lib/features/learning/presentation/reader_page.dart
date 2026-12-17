import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_theme.dart';

class ReaderPage extends StatefulWidget {
  const ReaderPage({super.key, this.initialPage = 1});
  final int initialPage;
  @override
  State<ReaderPage> createState() => _ReaderPageState();
}
class _ReaderPageState extends State<ReaderPage> {
  late final PdfControllerPinch _controller;
  int _page = 1;
  int _pages = 309;
  int? _bookmark;
  static const _chapters = <(String, int)>[
    ('فصل اول: احکام', 7),
    ('فصل دوم: تاریخ اسلام', 59),
    ('فصل سوم: حکومت اسلامی', 113),
    ('فصل چهارم: اخلاق و تربیت اسلامی', 138),
    ('فصل پنجم: آشنایی با انقلاب و نظام جمهوری اسلامی', 166),
    ('فصل ششم: اصول عقاید شیعه', 208),
  ];
  @override
  void initState() {
    super.initState();
    _page = widget.initialPage.clamp(1, 309);
    _controller = PdfControllerPinch(document: PdfDocument.openAsset('assets/books/mesbah1-book.pdf'), initialPage: _page);
    _loadBookmark();
  }
  Future<void> _loadBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() => _bookmark = prefs.getInt('bookmarked_page'));
  }
  Future<void> _savePage(int page) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('last_read_page', page);
  }
  Future<void> _toggleBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    if (_bookmark == _page) {
      await prefs.remove('bookmarked_page');
      if (mounted) setState(() => _bookmark = null);
    } else {
      await prefs.setInt('bookmarked_page', _page);
      if (mounted) setState(() => _bookmark = _page);
    }
  }
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  void _showChapters() {
    showModalBottomSheet<void>(context: context, backgroundColor: MisbahColors.paper, showDragHandle: true, builder: (context) => SafeArea(child: ListView(shrinkWrap: true, padding: const EdgeInsets.fromLTRB(16, 4, 16, 20), children: [
      const Padding(padding: EdgeInsets.all(12), child: Text('فهرست فصل‌ها', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700))),
      for (final chapter in _chapters)
        ListTile(title: Text(chapter.$1), subtitle: Text('صفحه چاپی ${chapter.$2 + 11}'), trailing: const Icon(Icons.chevron_left_rounded), onTap: () {
          Navigator.pop(context);
          _controller.jumpToPage(chapter.$2);
          setState(() => _page = chapter.$2);
          _savePage(chapter.$2);
        }),
    ])));
  }
  @override
  Widget build(BuildContext context) {
    final bookmarked = _bookmark == _page;
    return Scaffold(
      appBar: AppBar(title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('مصباح ۱', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        Text('نسخه آفلاین کتاب', style: TextStyle(fontSize: 10, color: MisbahColors.muted)),
      ]), actions: [
        IconButton(tooltip: 'فهرست فصل‌ها', onPressed: _showChapters, icon: const Icon(Icons.format_list_bulleted_rounded)),
        IconButton(tooltip: bookmarked ? 'حذف نشانک' : 'نشانک‌گذاری این صفحه', onPressed: _toggleBookmark, icon: Icon(bookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, color: MisbahColors.gold)),
      ]),
      body: Column(children: [
        Expanded(child: PdfViewPinch(controller: _controller, onPageChanged: (page) {
          setState(() => _page = page);
          _savePage(page);
        }, onDocumentLoaded: (document) => setState(() => _pages = document.pagesCount), builders: PdfViewPinchBuilders<DefaultBuilderOptions>(
          options: const DefaultBuilderOptions(),
          documentLoaderBuilder: (_) => const Center(child: CircularProgressIndicator()),
          pageLoaderBuilder: (_) => const Center(child: CircularProgressIndicator()),
          errorBuilder: (_, error) => Center(child: Padding(padding: const EdgeInsets.all(24), child: Text('باز کردن کتاب با خطا روبه‌رو شد.\n$error', textAlign: TextAlign.center))),
        ))),
        Container(padding: const EdgeInsets.fromLTRB(14, 9, 14, 12), decoration: BoxDecoration(color: MisbahColors.paper, border: Border(top: BorderSide(color: MisbahColors.line))), child: Row(children: [
          IconButton(onPressed: _page > 1 ? () => _controller.previousPage(duration: const Duration(milliseconds: 220), curve: Curves.easeOut) : null, icon: const Icon(Icons.chevron_right_rounded)),
          Expanded(child: Center(child: Text('$_page  از  $_pages', style: const TextStyle(fontWeight: FontWeight.w600, color: MisbahColors.ink)))),
          IconButton(onPressed: _page < _pages ? () => _controller.nextPage(duration: const Duration(milliseconds: 220), curve: Curves.easeOut) : null, icon: const Icon(Icons.chevron_left_rounded)),
        ])),
      ]),
    );
  }
}

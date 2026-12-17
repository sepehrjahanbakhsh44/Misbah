import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_theme.dart';
import '../../learning/presentation/reader_page.dart';
class _Chapter {
  const _Chapter(this.title, this.page);
  final String title;
  final int page;
}
class TextReaderPage extends StatefulWidget {
  const TextReaderPage({super.key});
  @override
  State<TextReaderPage> createState() => _TextReaderPageState();
}
class _TextReaderPageState extends State<TextReaderPage> {
  static const chapters = <_Chapter>[
    _Chapter('احکام', 19),
    _Chapter('تاریخ اسلام', 71),
    _Chapter('حکومت اسلامی', 125),
    _Chapter('اخلاق و تربیت اسلامی', 150),
    _Chapter('آشنایی با انقلاب و نظام جمهوری اسلامی', 178),
    _Chapter('اصول عقاید شیعه', 220),
  ];
  int _selected = 0;
  double _fontSize = 17;
  bool _showChapters = true;
  int _lastPage = 1;
  @override
  void initState() { super.initState(); _loadLastPage(); }
  Future<void> _loadLastPage() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() => _lastPage = prefs.getInt('last_read_page') ?? 1);
  }
  Future<void> _openPdf(int page) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => ReaderPage(initialPage: page)));
    _loadLastPage();
  }
  @override
  Widget build(BuildContext context) {
    final chapter = chapters[_selected];
    return Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('مطالعه مصباح ۱', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          Text('متن بازآرایی‌شده • نسخه آفلاین', style: TextStyle(fontSize: 10, color: MisbahColors.muted)),
        ]),
        actions: [
          IconButton(tooltip: 'فهرست فصل‌ها',
            onPressed: () => setState(() => _showChapters = !_showChapters),
            icon: const Icon(Icons.format_list_bulleted_rounded)),
          PopupMenuButton<double>(tooltip: 'اندازه متن', icon: const Icon(Icons.text_fields_rounded),
            onSelected: (value) => setState(() => _fontSize = value),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 15, child: Text('متن کوچک')),
              PopupMenuItem(value: 17, child: Text('متن متوسط')),
              PopupMenuItem(value: 20, child: Text('متن بزرگ')),
              PopupMenuItem(value: 23, child: Text('متن خیلی بزرگ')),
            ]),
        ]),
      body: Column(children: [
        if (_showChapters) SizedBox(height: 112, child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12), scrollDirection: Axis.horizontal,
          itemCount: chapters.length, separatorBuilder: (_, __) => const SizedBox(width: 9),
          itemBuilder: (context, index) {
            final item = chapters[index];
            final selected = index == _selected;
            return InkWell(borderRadius: BorderRadius.circular(14),
              onTap: () => setState(() => _selected = index),
              child: Container(width: 185, padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: selected ? MisbahColors.emerald : MisbahColors.paper,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: selected ? MisbahColors.emerald : MisbahColors.line)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('فصل ' + (index + 1).toString(), style: TextStyle(
                      color: selected ? MisbahColors.goldLight : MisbahColors.gold, fontSize: 11)),
                    Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: selected ? Colors.white : MisbahColors.ink,
                        fontWeight: FontWeight.w700, fontSize: 12)),
                    Text('ارجاع PDF: صفحه ' + item.page.toString(), style: TextStyle(
                      color: selected ? Colors.white70 : MisbahColors.muted, fontSize: 10)),
                  ])));
          })),
        Expanded(child: ListView(padding: const EdgeInsets.fromLTRB(22,18,22,28), children: [
          Text(chapter.title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Row(children: [
            const Icon(Icons.menu_book_rounded, size: 16, color: MisbahColors.gold),
            const SizedBox(width: 6),
            Text('صفحه مرجع PDF: ' + chapter.page.toString(),
              style: Theme.of(context).textTheme.bodyMedium),
          ]),
          const SizedBox(height: 22),
          Container(padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: MisbahColors.paper,
              borderRadius: BorderRadius.circular(18), border: Border.all(color: MisbahColors.line)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.article_outlined, color: MisbahColors.gold, size: 28),
              const SizedBox(height: 12),
              Text('متن تأییدشده این فصل هنوز به قالب متنی برنامه منتقل نشده است.',
                style: TextStyle(color: MisbahColors.ink, fontSize: _fontSize,
                  height: 2, fontWeight: FontWeight.w600)),
              const SizedBox(height: 9),
              Text('برای حفظ امانت علمی، متن استخراج‌نشده نمایش داده نمی‌شود. نسخه PDF اصلی همچنان مرجع این بخش است.',
                style: TextStyle(color: MisbahColors.muted, fontSize: _fontSize - 2, height: 2)),
              const SizedBox(height: 18),
              FilledButton.icon(onPressed: () => _openPdf(chapter.page),
                icon: const Icon(Icons.picture_as_pdf_outlined),
                label: const Text('مشاهده متن در PDF اصلی')),
            ])),
          const SizedBox(height: 20),
          Text('آخرین صفحه مطالعه‌شده در PDF: ' + _lastPage.toString(),
            style: Theme.of(context).textTheme.bodyMedium),
        ])),
      ]),
    );
  }
}
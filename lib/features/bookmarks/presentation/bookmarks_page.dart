import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_theme.dart';
import '../../learning/presentation/reader_page.dart';
class BookmarksPage extends StatefulWidget {
  const BookmarksPage({super.key});
  @override
  State<BookmarksPage> createState() => _BookmarksPageState();
}
class _BookmarksPageState extends State<BookmarksPage> {
  int? _page;
  bool _loading = true;
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() { _page = prefs.getInt('bookmarked_page'); _loading = false; });
  }
  Future<void> _remove() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('bookmarked_page');
    if (mounted) setState(() => _page = null);
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('نشانک‌ها')),
    body: _loading ? const Center(child: CircularProgressIndicator())
      : _page == null
        ? Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(
          mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.bookmark_border_rounded, size: 46, color: MisbahColors.gold),
            const SizedBox(height: 12),
            Text('هنوز نشانکی ثبت نشده است.', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 5),
            Text('هنگام مطالعه می‌توانید صفحه‌ای را نشانک‌گذاری کنید.',
              textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
          ])))
        : ListView(padding: const EdgeInsets.all(20), children: [
          Card(child: ListTile(
            leading: const Icon(Icons.bookmark_rounded, color: MisbahColors.gold),
            title: const Text('مصباح ۱'),
            subtitle: Text('صفحه PDF شماره ' + _page.toString()),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
              builder: (_) => ReaderPage(initialPage: _page!))),
            trailing: IconButton(tooltip: 'حذف نشانک', onPressed: _remove,
              icon: const Icon(Icons.delete_outline_rounded)),
          )),
        ]),
  );
}
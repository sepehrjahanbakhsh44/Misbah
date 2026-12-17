import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_theme.dart';
import '../../learning/presentation/reader_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  int _lastPage = 1;
  @override
  void initState() { super.initState(); _loadProgress(); }
  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() => _lastPage = prefs.getInt('last_read_page') ?? 1);
  }
  Future<void> _openReader({int? page}) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ReaderPage(initialPage: page ?? _lastPage)));
    _loadProgress();
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: CustomScrollView(slivers: [
      SliverPadding(padding: const EdgeInsets.fromLTRB(22, 22, 22, 30), sliver: SliverList(delegate: SliverChildListDelegate([
        Row(children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(color: MisbahColors.midnight, borderRadius: BorderRadius.circular(16), border: Border.all(color: MisbahColors.gold.withOpacity(.55))), child: const Icon(Icons.menu_book_rounded, color: MisbahColors.goldLight, size: 25)),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('مِصباح', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 21)),
            const Text('کتابخانه‌ای برای مطالعه و تأمل', style: TextStyle(color: MisbahColors.muted, fontSize: 11)),
          ]),
          const Spacer(), const Icon(Icons.wifi_off_rounded, color: MisbahColors.green),
        ]),
        const SizedBox(height: 34),
        Container(height: 1, decoration: const BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, MisbahColors.gold, Colors.transparent]))),
        const SizedBox(height: 34),
        Text('مطالعه‌ای آرام، بی‌وقفه', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        const Text('متن اصلی کتاب، بدون خلاصه‌سازی یا محتوای افزوده؛ همیشه در دسترس و بدون نیاز به اینترنت.', style: TextStyle(color: MisbahColors.muted, height: 2)),
        const SizedBox(height: 28),
        Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(borderRadius: BorderRadius.circular(26), gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [MisbahColors.midnightSoft, MisbahColors.midnight]), boxShadow: [BoxShadow(color: MisbahColors.midnight.withOpacity(.15), blurRadius: 22, offset: const Offset(0, 12))]), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('کتاب همراه', style: TextStyle(color: MisbahColors.goldLight, fontSize: 12)),
          const SizedBox(height: 18),
          const Text('مصباح ۱', style: TextStyle(color: MisbahColors.ivory, fontSize: 28, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text('ویرایش سوم  •  ناشر: زمزم هدایت', style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 18),
          Row(children: [
            const Icon(Icons.auto_stories_rounded, color: MisbahColors.goldLight, size: 18),
            const SizedBox(width: 8),
            const Expanded(child: Text('نسخه کامل PDF • ۳۰۹ صفحه', style: TextStyle(color: Colors.white70, fontSize: 12))),
            FilledButton(onPressed: () => _openReader(page: 1), style: FilledButton.styleFrom(backgroundColor: MisbahColors.gold, foregroundColor: MisbahColors.midnight), child: const Text('شروع مطالعه')),
          ]),
        ])),
        const SizedBox(height: 22),
        Material(color: MisbahColors.paper, borderRadius: BorderRadius.circular(20), child: InkWell(borderRadius: BorderRadius.circular(20), onTap: () => _openReader(), child: Padding(padding: const EdgeInsets.all(17), child: Row(children: [
          const Icon(Icons.bookmark_added_outlined, color: MisbahColors.gold, size: 27),
          const SizedBox(width: 13),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('ادامه مطالعه', style: TextStyle(fontWeight: FontWeight.w700, color: MisbahColors.ink)),
            const SizedBox(height: 3),
            Text('آخرین صفحه مطالعه‌شده: $_lastPage', style: const TextStyle(color: MisbahColors.muted, fontSize: 12)),
          ])),
          const Icon(Icons.chevron_left_rounded, color: MisbahColors.muted),
        ])))),
        const SizedBox(height: 30),
        const Center(child: Text('✦  ❧  ✦', style: TextStyle(color: MisbahColors.gold, fontSize: 22))),
        const SizedBox(height: 8),
        const Center(child: Text('تمام صفحات کتاب داخل بسته برنامه قرار می‌گیرند و پس از نصب، بدون اینترنت در دسترس‌اند.', style: TextStyle(color: MisbahColors.muted, fontSize: 11))),
      ]))),
    ])),
  );
}

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_theme.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.onContinue});
  final VoidCallback onContinue;
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  int _lastPage = 1;
  static const _totalPages = 309;
  @override
  void initState() { super.initState(); _loadProgress(); }
  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() => _lastPage = (prefs.getInt('last_read_page') ?? 1).clamp(1, _totalPages));
  }
  @override
  Widget build(BuildContext context) {
    final progress = _lastPage / _totalPages;
    return Scaffold(body: SafeArea(child: RefreshIndicator(
      onRefresh: _loadProgress,
      child: CustomScrollView(physics: const AlwaysScrollableScrollPhysics(),
        slivers: [SliverPadding(padding: const EdgeInsets.fromLTRB(20,20,20,30),
          sliver: SliverList(delegate: SliverChildListDelegate([
            Row(children: [
              Container(width: 48, height: 48,
                decoration: BoxDecoration(color: MisbahColors.emerald,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: MisbahColors.gold.withOpacity(.7))),
                child: const Icon(Icons.menu_book_rounded, color: MisbahColors.goldLight, size: 26)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('مِصباح', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22)),
                const Text('کتابخانه‌ای برای مطالعه و تأمل',
                  style: TextStyle(color: MisbahColors.muted, fontSize: 11)),
              ])),
              const Icon(Icons.wifi_off_rounded, color: MisbahColors.emeraldSoft),
            ]),
            const SizedBox(height: 30),
            Text('به مطالعه بازگردید', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 6),
            Text('نسخه PDF مرجع کتاب، بدون نیاز به اینترنت در دسترس است. متن بازآرایی‌شده پس از استخراج و بازبینی به برنامه افزوده خواهد شد.',
              style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 22),
            Container(padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [MisbahColors.emerald, MisbahColors.emeraldDeep]),
                boxShadow: [BoxShadow(color: MisbahColors.emerald.withOpacity(.14),
                  blurRadius: 22, offset: const Offset(0,10))]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Row(children: [
                  Icon(Icons.auto_stories_rounded, color: MisbahColors.goldLight),
                  SizedBox(width: 8),
                  Text('کتاب همراه', style: TextStyle(color: MisbahColors.goldLight, fontSize: 12)),
                ]),
                const SizedBox(height: 18),
                const Text('مصباح ۱', style: TextStyle(color: MisbahColors.ivory,
                  fontSize: 28, fontWeight: FontWeight.w800)),
                const SizedBox(height: 5),
                const Text('ویرایش سوم • ناشر: زمزم هدایت',
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 18),
                Row(children: [
                  const Expanded(child: Text('نسخه PDF • ۳۰۹ صفحه',
                    style: TextStyle(color: Colors.white70, fontSize: 12))),
                  FilledButton(onPressed: widget.onContinue,
                    style: FilledButton.styleFrom(backgroundColor: MisbahColors.gold,
                      foregroundColor: MisbahColors.emeraldDeep),
                    child: const Text('مطالعه کتاب')),
                ]),
              ])),
            const SizedBox(height: 18),
            Card(color: MisbahColors.paper, child: InkWell(
              borderRadius: BorderRadius.circular(18), onTap: widget.onContinue,
              child: Padding(padding: const EdgeInsets.all(18), child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Icon(Icons.bookmark_added_outlined, color: MisbahColors.gold, size: 25),
                    const SizedBox(width: 10),
                    Expanded(child: Text('ادامه مطالعه',
                      style: Theme.of(context).textTheme.titleMedium)),
                    const Icon(Icons.chevron_left_rounded, color: MisbahColors.muted),
                  ]),
                  const SizedBox(height: 12),
                  Text('آخرین صفحه ثبت‌شده: $_lastPage از $_totalPages',
                    style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 10),
                  ClipRRect(borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(value: progress, minHeight: 6,
                      backgroundColor: MisbahColors.line, color: MisbahColors.gold)),
                ])))),
            const SizedBox(height: 20),
            const Row(children: [
              Icon(Icons.offline_pin_outlined, color: MisbahColors.emeraldSoft, size: 19),
              SizedBox(width: 7),
              Expanded(child: Text('کتاب پس از نصب، به‌صورت آفلاین قابل دسترسی است.',
                style: TextStyle(color: MisbahColors.muted, fontSize: 11))),
            ]),
          ]))),
        ])),
    )));
  }
}
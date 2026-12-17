import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key, required this.onOpenBook});
  final VoidCallback onOpenBook;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('کتابخانه')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Text('کتاب‌های در دسترس', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      Text('نسخه‌های موجود در بسته آفلاین برنامه.', style: Theme.of(context).textTheme.bodyMedium),
      const SizedBox(height: 20),
      Card(child: Padding(padding: const EdgeInsets.all(18), child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: 76, height: 104,
            decoration: BoxDecoration(color: MisbahColors.emerald,
              borderRadius: BorderRadius.circular(10), border: Border.all(color: MisbahColors.gold)),
            child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.menu_book_rounded, color: MisbahColors.goldLight, size: 34),
              SizedBox(height: 8),
              Text('مِصباح', style: TextStyle(color: MisbahColors.ivory, fontWeight: FontWeight.w700, fontSize: 12)),
              Text('۱', style: TextStyle(color: MisbahColors.goldLight, fontSize: 12)),
            ])),
          const SizedBox(width: 15),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('مصباح ۱', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            const Text('ویرایش سوم • زمزم هدایت', style: TextStyle(color: MisbahColors.muted, fontSize: 11)),
            const SizedBox(height: 7),
            Text('PDF آفلاین • ۳۰۹ صفحه', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 12),
            FilledButton(onPressed: onOpenBook, child: const Text('باز کردن کتاب')),
          ])),
        ]))),
    ]),
  );
}
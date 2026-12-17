import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../learning/presentation/lesson_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static const _destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home_rounded),
      label: 'خانه',
    ),
    NavigationDestination(
      icon: Icon(Icons.menu_book_outlined),
      selectedIcon: Icon(Icons.menu_book_rounded),
      label: 'کتابخانه',
    ),
    NavigationDestination(
      icon: Icon(Icons.bookmark_border_rounded),
      selectedIcon: Icon(Icons.bookmark_rounded),
      label: 'نشان‌شده‌ها',
    ),
    NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings_rounded),
      label: 'تنظیمات',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: _selectedIndex == 0
              ? const _HomeContent(key: ValueKey('home'))
              : _PlaceholderContent(
                  key: ValueKey(_selectedIndex),
                  title: _destinations[_selectedIndex].label,
                ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        destinations: _destinations,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const _TopBar(),
              const SizedBox(height: 30),
              Text(
                'آرامش، از دانستن آغاز می‌شود',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'به فضای مطالعه و اندیشه در مصباح خوش آمدید.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 26),
              const _FeaturedCard(),
              const SizedBox(height: 30),
              const _SectionHeading(
                title: 'دسترسی سریع',
                subtitle: 'آنچه برای مطالعه نیاز دارید',
              ),
              const SizedBox(height: 15),
              const _QuickActions(),
              const SizedBox(height: 30),
              const _SectionHeading(
                title: 'ادامه مطالعه',
                subtitle: 'بازگشت به آخرین محتوای مطالعه‌شده',
              ),
              const SizedBox(height: 15),
              const _ContinueReadingCard(),
            ]),
          ),
        ),
      ],
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: MisbahColors.midnight,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.auto_awesome_rounded,
            color: MisbahColors.goldLight,
            size: 23,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'مِصباح',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 20,
                    letterSpacing: 0.2,
                  ),
            ),
            const Text(
              'روشنایی در مسیر دانایی',
              style: TextStyle(
                color: MisbahColors.muted,
                fontSize: 11,
              ),
            ),
          ],
        ),
        const Spacer(),
        IconButton.filledTonal(
          onPressed: () {},
          tooltip: 'جست‌وجو',
          icon: const Icon(Icons.search_rounded),
        ),
        const SizedBox(width: 4),
        IconButton(
          onPressed: () {},
          tooltip: 'اعلان‌ها',
          icon: const Icon(Icons.notifications_none_rounded),
        ),
      ],
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [MisbahColors.midnightSoft, MisbahColors.midnight],
        ),
        boxShadow: [
          BoxShadow(
            color: MisbahColors.midnight.withOpacity(0.16),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: -12,
            top: -18,
            child: Icon(
              Icons.blur_circular,
              size: 135,
              color: MisbahColors.gold.withOpacity(0.08),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: MisbahColors.gold.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: MisbahColors.gold.withOpacity(0.35),
                  ),
                ),
                child: const Text(
                  'پیشنهاد امروز',
                  style: TextStyle(
                    color: MisbahColors.goldLight,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'لحظه‌ای برای تأمل',
                style: TextStyle(
                  color: MisbahColors.ivory,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'دانایی، چراغی است که مسیر را روشن می‌کند.',
                style: TextStyle(
                  color: Color(0xFFD4D9DC),
                  fontSize: 13,
                  height: 1.8,
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const LessonPage(),
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: MisbahColors.gold,
                  foregroundColor: MisbahColors.midnight,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 17,
                    vertical: 12,
                  ),
                ),
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text('شروع مطالعه'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 3),
              Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
        const Icon(
          Icons.more_horiz_rounded,
          color: MisbahColors.muted,
        ),
      ],
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.auto_stories_rounded, 'مطالعه', MisbahColors.midnight),
      (Icons.category_outlined, 'موضوعات', Color(0xFF667C70)),
      (Icons.headphones_rounded, 'صوتی', Color(0xFF9A8054)),
      (Icons.history_rounded, 'تاریخچه', Color(0xFF6D7188)),
    ];

    return Row(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          Expanded(
            child: _QuickAction(
              icon: items[i].$1,
              label: items[i].$2,
              color: items[i].$3,
            ),
          ),
          if (i != items.length - 1) const SizedBox(width: 10),
        ],
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 5),
      decoration: BoxDecoration(
        color: MisbahColors.paper,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: MisbahColors.line),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 9),
          Text(
            label,
            style: const TextStyle(
              color: MisbahColors.ink,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContinueReadingCard extends StatelessWidget {
  const _ContinueReadingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: MisbahColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: MisbahColors.line),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 70,
            decoration: BoxDecoration(
              color: MisbahColors.ivory,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: MisbahColors.gold,
              size: 30,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'هنوز محتوایی نخوانده‌اید',
                  style: TextStyle(
                    color: MisbahColors.ink,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'با انتخاب یک کتاب یا موضوع، مطالعه را آغاز کنید.',
                  style: TextStyle(
                    color: MisbahColors.muted,
                    fontSize: 11,
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_left_rounded,
            color: MisbahColors.muted,
          ),
        ],
      ),
    );
  }
}

class _PlaceholderContent extends StatelessWidget {
  const _PlaceholderContent({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.construction_rounded,
            color: MisbahColors.gold,
            size: 38,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 5),
          const Text(
            'این بخش در مرحله بعدی توسعه پیاده‌سازی می‌شود.',
          ),
        ],
      ),
    );
  }
}

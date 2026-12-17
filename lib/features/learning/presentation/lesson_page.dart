import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class LessonPage extends StatefulWidget {
  const LessonPage({super.key});

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  int? _selectedAnswer;
  bool _bookmarked = false;

  static const _answers = [
    'برای اینکه دیگران از اشتباه ما باخبر نشوند.',
    'برای حفظ اعتماد و رعایت حق دیگران.',
    'فقط برای جلوگیری از مجازات قانونی.',
  ];

  @override
  Widget build(BuildContext context) {
    final answered = _selectedAnswer != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('درس‌نامه اخلاق و تربیت'),
        actions: [
          IconButton(
            tooltip: _bookmarked ? 'حذف نشانک' : 'افزودن نشانک',
            onPressed: () => setState(() => _bookmarked = !_bookmarked),
            icon: Icon(
              _bookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: MisbahColors.gold,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            _LessonHero(bookmarked: _bookmarked),
            const SizedBox(height: 22),
            const _SourceLabel(),
            const SizedBox(height: 10),
            Text(
              'امانت‌داری و راست‌گویی',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            const Text(
              'یک درس کوتاه درباره اعتماد؛ چیزی که در رفتارهای کوچک روزانه ساخته می‌شود.',
              style: TextStyle(color: MisbahColors.muted, height: 1.9, fontSize: 14),
            ),
            const SizedBox(height: 22),
            const _SectionTitle(number: '۰۱', title: 'ایده اصلی'),
            const SizedBox(height: 10),
            const _BodyCard(
              child: Text(
                'راست‌گویی یعنی سخن و گزارش ما با آنچه واقعاً می‌دانیم هماهنگ باشد. امانت‌داری نیز تنها نگهداری از یک وسیله نیست؛ مسئولیت، اطلاعات، زمان و اعتماد دیگران هم می‌توانند امانت باشند.',
                style: TextStyle(color: MisbahColors.ink, height: 2, fontSize: 14),
              ),
            ),
            const SizedBox(height: 20),
            const _SectionTitle(number: '۰۲', title: 'در زندگی روزمره'),
            const SizedBox(height: 10),
            const _ScenarioCard(
              icon: Icons.assignment_turned_in_outlined,
              title: 'مسئولیت‌پذیری',
              description: 'اگر انجام کاری را پذیرفته‌ایم، وضعیت آن را صادقانه گزارش کنیم؛ حتی وقتی کار طبق برنامه پیش نرفته است.',
            ),
            const SizedBox(height: 10),
            const _ScenarioCard(
              icon: Icons.lock_outline_rounded,
              title: 'حفظ اعتماد',
              description: 'اطلاعات یا وسیله‌ای را که به ما سپرده‌اند، بدون اجازه در اختیار دیگران نگذاریم.',
            ),
            const SizedBox(height: 10),
            const _ScenarioCard(
              icon: Icons.chat_bubble_outline_rounded,
              title: 'گفتار صادقانه',
              description: 'در نقل یک اتفاق، دانسته‌های خود را از حدس و برداشت شخصی جدا کنیم.',
            ),
            const SizedBox(height: 22),
            const _SectionTitle(number: '۰۳', title: 'مرور تعاملی'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: MisbahColors.midnight,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'یک موقعیت را تصور کن',
                    style: TextStyle(color: MisbahColors.goldLight, fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'دوستی وسیله‌ای را به تو امانت داده است و تو متوجه می‌شوی آن وسیله آسیب دیده. کدام رفتار به مفهوم امانت‌داری و راست‌گویی نزدیک‌تر است؟',
                    style: TextStyle(color: MisbahColors.ivory, height: 1.9, fontSize: 14),
                  ),
                  const SizedBox(height: 14),
                  for (var i = 0; i < _answers.length; i++) ...[
                    _AnswerTile(
                      text: _answers[i],
                      selected: _selectedAnswer == i,
                      correct: i == 1,
                      reveal: answered,
                      onTap: () => setState(() => _selectedAnswer = i),
                    ),
                    if (i != _answers.length - 1) const SizedBox(height: 8),
                  ],
                  if (answered) ...[
                    const SizedBox(height: 12),
                    Text(
                      _selectedAnswer == 1
                          ? 'آفرین؛ پاسخ درست همین است. صداقت و مسئولیت‌پذیری به حفظ اعتماد کمک می‌کند.'
                          : 'یک بار دیگر فکر کن: کدام گزینه هم حقیقت را بیان می‌کند و هم حق صاحب امانت را رعایت می‌کند؟',
                      style: TextStyle(
                        color: _selectedAnswer == 1 ? MisbahColors.goldLight : Colors.white70,
                        height: 1.8,
                        fontSize: 13,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () => setState(() => _selectedAnswer = null),
                        child: const Text('تلاش دوباره'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 22),
            const _SectionTitle(number: '۰۴', title: 'جمع‌بندی'),
            const SizedBox(height: 10),
            const _BodyCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Takeaway(text: 'راست‌گویی، بیان صادقانه واقعیت است.'),
                  _Takeaway(text: 'امانت‌داری، مراقبت از چیزی است که به ما سپرده شده است.'),
                  _Takeaway(text: 'اعتماد با رفتارهای کوچک و پیوسته شکل می‌گیرد.'),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'این متن، توضیح آموزشیِ بازنویسی‌شده برای نمونه اپلیکیشن است و نقل مستقیم از کتاب نیست.',
              textAlign: TextAlign.center,
              style: TextStyle(color: MisbahColors.muted, fontSize: 11, height: 1.8),
            ),
          ],
        ),
      ),
    );
  }
}

class _LessonHero extends StatelessWidget {
  const _LessonHero({required this.bookmarked});
  final bool bookmarked;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 174,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [MisbahColors.midnightSoft, MisbahColors.midnight],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            bottom: -18,
            child: Icon(Icons.verified_user_outlined, size: 124, color: MisbahColors.gold.withOpacity(.13)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('فصل چهارم  •  اخلاق و تربیت اسلامی', style: TextStyle(color: MisbahColors.goldLight, fontSize: 11)),
              const Spacer(),
              const Text('اعتماد، سرمایه‌ای\\nبرای زندگی', style: TextStyle(color: MisbahColors.ivory, fontSize: 23, height: 1.6, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.menu_book_outlined, color: Colors.white70, size: 14),
                  const SizedBox(width: 6),
                  const Text('مطالعه ۴ دقیقه‌ای', style: TextStyle(color: Colors.white70, fontSize: 11)),
                  const Spacer(),
                  if (bookmarked) const Icon(Icons.bookmark_rounded, color: MisbahColors.goldLight, size: 18),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SourceLabel extends StatelessWidget {
  const _SourceLabel();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 7,
      runSpacing: 7,
      children: [
        _Pill(text: 'مستند به کتاب مصباح'),
        _Pill(text: 'صفحات چاپی ۱۶۲ تا ۱۶۴'),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: MisbahColors.gold.withOpacity(.13), borderRadius: BorderRadius.circular(30)),
      child: Text(text, style: const TextStyle(color: MisbahColors.ink, fontSize: 10, fontWeight: FontWeight.w600)),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.number, required this.title});
  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(number, style: const TextStyle(color: MisbahColors.gold, fontSize: 13, fontWeight: FontWeight.w800)),
        const SizedBox(width: 10),
        Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 17)),
      ],
    );
  }
}

class _BodyCard extends StatelessWidget {
  const _BodyCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(color: MisbahColors.paper, borderRadius: BorderRadius.circular(19), border: Border.all(color: MisbahColors.line)),
      child: child,
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({required this.icon, required this.title, required this.description});
  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return _BodyCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: MisbahColors.ivory, borderRadius: BorderRadius.circular(13)),
            child: Icon(icon, color: MisbahColors.gold),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: MisbahColors.ink, fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(color: MisbahColors.muted, height: 1.8, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({required this.text, required this.selected, required this.correct, required this.reveal, required this.onTap});
  final String text;
  final bool selected;
  final bool correct;
  final bool reveal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final showCorrect = reveal && correct;
    final showWrong = reveal && selected && !correct;
    final borderColor = showCorrect ? MisbahColors.gold : showWrong ? Colors.redAccent : Colors.white24;

    return InkWell(
      onTap: reveal ? null : onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: showCorrect ? MisbahColors.gold.withOpacity(.15) : Colors.white.withOpacity(.05),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          children: [
            Icon(
              showCorrect ? Icons.check_circle_rounded : showWrong ? Icons.cancel_rounded : selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: showCorrect ? MisbahColors.goldLight : showWrong ? Colors.redAccent : Colors.white70,
              size: 19,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: const TextStyle(color: MisbahColors.ivory, fontSize: 12, height: 1.7))),
          ],
        ),
      ),
    );
  }
}

class _Takeaway extends StatelessWidget {
  const _Takeaway({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_outline_rounded, color: MisbahColors.gold, size: 18),
          const SizedBox(width: 9),
          Expanded(child: Text(text, style: const TextStyle(color: MisbahColors.ink, fontSize: 13, height: 1.8))),
        ],
      ),
    );
  }
}

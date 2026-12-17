# معماری فنی مصباح

## تصمیم معماری
ساختار Feature-first با مرزبندی لایه‌ای انتخاب شده است. هر قابلیت، مالک کدهای رابط کاربری، منطق دامنه و دسترسی به داده‌های خودش خواهد بود.

## ساختار هدف

```
lib/
  app/
    app.dart
    router/
  core/
    theme/
    typography/
    design_system/
    errors/
    utils/
  features/
    home/
      data/
      domain/
      presentation/
    library/
      data/
      domain/
      presentation/
    reader/
      data/
      domain/
      presentation/
    bookmarks/
      data/
      domain/
      presentation/
    search/
      data/
      domain/
      presentation/
    settings/
      data/
      domain/
      presentation/
```

## قواعد وابستگی
- Presentation فقط از قراردادهای Domain و اجزای Core استفاده می‌کند.
- Domain مستقل از Flutter و جزئیات ذخیره‌سازی باقی می‌ماند.
- Data قراردادهای Repository در Domain را پیاده‌سازی می‌کند.
- دسترسی مستقیم Widgetها به دیتابیس ممنوع است.
- مدل‌های API یا دیتابیس نباید مستقیماً وارد لایه Presentation شوند.

## وضعیت و مسیریابی
در گام نخست، ناوبری ساده و وضعیت محلی صفحه کافی است. با اضافه‌شدن قابلیت‌های واقعی، مدیریت وضعیت (ترجیحاً Riverpod) و مسیریابی نام‌دار (go_router) به‌صورت متمرکز اضافه می‌شوند.

## ذخیره‌سازی
برای محتوای ساختاریافته و آفلاین، ابتدا نیازهای داده و حجم محتوا بررسی می‌شود؛ سپس SQLite با Drift یا Isar انتخاب خواهد شد. تصمیم نهایی پیش از پیاده‌سازی مخزن داده ثبت می‌شود.

## انیمیشن و عملکرد
- انیمیشن‌های انتقال صفحه کوتاه و هدفمند باشند.
- برای تعاملات ساده از AnimatedSwitcher و implicit animations استفاده شود.
- برای موشن‌های برند و تصویرسازی پیچیده، Rive پس از طراحی دارایی‌ها ارزیابی شود.
- از rebuild غیرضروری، تصاویر حجیم و افکت‌های blur گسترده پرهیز شود.

## اصول کیفیت
- تست واحد برای منطق Domain
- تست Widget برای اجزای کلیدی
- تست یکپارچه برای جریان مطالعه و ذخیره نشانک
- رعایت RTL، مقیاس متن و دسترس‌پذیری

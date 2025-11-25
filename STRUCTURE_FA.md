# ساختار پروژه CamerAwesome

## 📁 ساختار اصلی پوشه‌ها

### 1️⃣ پوشه `lib/` - کد اصلی پلاگین
این پوشه شامل تمام کد Dart پلاگین است:

```
lib/
├── camerawesome.dart                    # فایل اصلی که همه چیز را export می‌کند
├── camerawesome_plugin.dart             # کلاس اصلی پلاگین با API های عمومی
├── camerawesome_platform_interface.dart # Interface برای پیاده‌سازی‌های مختلف پلتفرم
├── camerawesome_method_channel.dart     # پیاده‌سازی Method Channel
├── pigeon.dart                          # کد تولید شده توسط Pigeon (ارتباط با Native)
└── src/                                 # کدهای داخلی پلاگین
    ├── camera_characteristics/          # مشخصات دوربین
    ├── orchestrator/                    # مدیریت state و logic اصلی
    │   ├── adapters/                    # تبدیل‌کننده‌های داده
    │   ├── analysis/                    # تحلیل تصویر (AI, Barcode, Face detection)
    │   ├── file/                        # مدیریت فایل‌ها
    │   ├── models/                      # مدل‌های داده
    │   └── states/                      # State management
    ├── photofilters/                    # فیلترهای تصویر
    └── widgets/                         # ویجت‌های UI آماده
        ├── buttons/                     # دکمه‌های مختلف (capture, flash, switch)
        ├── filters/                     # UI فیلترها
        ├── layout/                      # چیدمان کلی
        ├── preview/                     # نمایش پیش‌نمایش دوربین
        ├── utils/                       # ابزارهای کمکی
        └── zoom/                        # کنترل زوم
```

### 2️⃣ پوشه `pigeons/` - تعریف API های Native
این پوشه برای ابزار **Pigeon** است که ارتباط بین Dart و کد Native را مدیریت می‌کند:

```
pigeons/
├── interface.dart  # تعریف API ها، کلاس‌ها و enum های مشترک
└── pigeon.sh       # اسکریپت برای generate کردن کد Native
```

**کاربرد Pigeon:**
- تولید خودکار کد Kotlin (Android) و Objective-C/Swift (iOS)
- Type-safe communication بین Dart و Native
- جلوگیری از خطاهای runtime در ارتباط با Native

**نحوه استفاده:**
```bash
# در Windows PowerShell:
dart run pigeon --input pigeons/interface.dart --dart_out lib/pigeon.dart ...

# یا در Linux/Mac:
bash pigeons/pigeon.sh
```

### 3️⃣ پوشه `docs/` - مستندات
این پوشه شامل مستندات کامل پلاگین است (احتمالاً برای Docusaurus):

```
docs/
├── getting_started/     # راهنمای شروع کار
├── widgets/             # مستندات ویجت‌ها
├── image_analysis/      # راهنمای تحلیل تصویر
├── migration_guides/    # راهنمای مهاجرت بین نسخه‌ها
├── appendix/            # پیوست‌ها (لایسنس، roadmap)
└── img/                 # تصاویر مستندات
```

### 4️⃣ پوشه `android/` - کد Native اندروید
```
android/
├── src/main/kotlin/     # کد Kotlin
└── build.gradle         # تنظیمات Gradle
```

### 5️⃣ پوشه `ios/` - کد Native iOS
```
ios/
├── Sources/             # کد Swift/Objective-C
└── camerawesome.podspec # تنظیمات CocoaPods
```

### 6️⃣ پوشه `example/` - نمونه استفاده
یک اپلیکیشن Flutter کامل برای نمایش قابلیت‌های پلاگین

### 7️⃣ پوشه `assets/` - فایل‌های استاتیک
```
assets/
└── icons/              # آیکون‌های مورد استفاده در UI
    ├── 1_1.png         # آیکون aspect ratio 1:1
    ├── 16_9.png        # آیکون aspect ratio 16:9
    ├── 4_3.png         # آیکون aspect ratio 4:3
    ├── expanded.png    # آیکون حالت expanded
    └── minimized.png   # آیکون حالت minimized
```

## 🔧 فایل‌های مهم

### `pubspec.yaml`
فایل تنظیمات اصلی پروژه که شامل:
- نام و نسخه پلاگین
- Dependencies (وابستگی‌ها)
- تنظیمات پلاگین برای Android و iOS
- لیست assets

### `analysis_options.yaml`
تنظیمات Linter و قوانین کدنویسی

### `.gitignore`
فایل‌هایی که نباید در Git ذخیره شوند

## 🚀 نحوه توسعه

### 1. تغییر در API های Native:
1. فایل `pigeons/interface.dart` را ویرایش کنید
2. دستور زیر را اجرا کنید:
```bash
dart run pigeon --input pigeons/interface.dart --dart_out lib/pigeon.dart --experimental_kotlin_out ./android/src/main/kotlin/com/apparence/camerawesome/cameraX/Pigeon.kt --experimental_kotlin_package "com.apparence.camerawesome.cameraX" --objc_source_out ./ios/Sources/camerawesome/Pigeon/Pigeon.m --objc_header_out ./ios/Sources/camerawesome/include/Pigeon.h
```
3. کد Native در Android و iOS به صورت خودکار generate می‌شود

### 2. اضافه کردن ویجت جدید:
- فایل جدید در `lib/src/widgets/` بسازید
- در فایل مربوطه export کنید

### 3. اضافه کردن فیلتر جدید:
- در `lib/src/photofilters/filters/` فیلتر را اضافه کنید
- در `lib/src/orchestrator/models/filters/awesome_filters.dart` export کنید

## 📦 Dependencies اصلی

- **carousel_slider**: برای نمایش carousel فیلترها
- **collection**: ابزارهای کار با collection ها
- **colorfilter_generator**: تولید فیلترهای رنگی
- **cross_file**: مدیریت فایل‌ها در پلتفرم‌های مختلف
- **image**: پردازش تصویر
- **path_provider**: دسترسی به مسیرهای فایل سیستم
- **rxdart**: Reactive programming
- **pigeon**: تولید کد Native (dev dependency)

## ✅ تغییرات انجام شده

1. ✅ ساختار پوشه `lib/lib` به `lib` منتقل شد
2. ✅ فایل `lib/camerawesome.dart` به عنوان entry point اصلی بروزرسانی شد
3. ✅ Import های اشتباه در `camerawesome_plugin.dart` اصلاح شد
4. ✅ کد Pigeon با موفقیت generate شد
5. ✅ تمام خطاهای analyze برطرف شد

## 🎯 مراحل بعدی

برای ادامه توسعه، می‌توانید:
1. کد Native اندروید و iOS را بررسی و بروزرسانی کنید
2. تست‌های واحد اضافه کنید
3. مستندات را کامل کنید
4. نمونه‌های بیشتری در پوشه example اضافه کنید

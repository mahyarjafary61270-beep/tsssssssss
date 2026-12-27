<div align="center">

<img src="assets/hero.svg" alt="TS3 Music Bot by Mahyar" width="100%">

<p dir="rtl"><b>ربات موزیک TeamSpeak 3، آمادهٔ اجرا روی Railway</b></p>

[امکانات](#features) • [راه‌اندازی](#setup) • [دستورها](#commands) • [رفع مشکل](#help)

</div>

<div dir="rtl">

<a name="features"></a>

## امکانات

<img src="assets/features.svg" alt="پخش استریم، جستجوی SoundCloud، پلی‌لیست، پنل وب، سطح دسترسی و Docker" width="100%">

## معماری

<img src="assets/stack.svg" alt="Railway، TS3AudioBot و TeamSpeak 3" width="100%">

<img src="assets/studio.svg" alt="هدفون و گرامافون نئونی" width="100%">

<a name="setup"></a>

## 🚀 راه‌اندازی

1. این ریپو را **Fork** کنید.
2. در [Railway](https://railway.com) بزنید: **New Project ← Deploy from GitHub repo**
3. متغیرهای زیر را در بخش **Variables** وارد کنید.
4. یک **Volume** با مسیر `/data` به سرویس وصل کنید.
5. از **Settings ← Networking** گزینهٔ **Generate Domain** را بزنید.

## ⚙️ متغیرها

| نام | توضیح | ضروری |
|---|---|:---:|
| `TS_ADDRESS` | آدرس سرور به شکل `host:port` | ✅ |
| `ADMIN_UID` | Unique ID ادمین | ✅ |
| `BOT_NAME` | نام بات | ➖ |
| `TS_CHANNEL` | کانال پیش‌فرض | ➖ |
| `TS_PASSWORD` | رمز سرور | ➖ |

> برای تغییر آدرس، نام، کانال یا رمز بعد از اولین اجرا، فایل `/data/bots/default/bot.toml` را حذف کنید.

<a name="commands"></a>

## 🎮 دستورها

| دستور | کاربرد | دسترسی |
|---|---|:---:|
| `!play <link>` | پخش لینک یا استریم | همه |
| `!sc <name>` | جستجو در SoundCloud | همه |
| `!pause` · `!stop` | توقف | همه |
| `!next` · `!previous` | آهنگ بعدی و قبلی | همه |
| `!volume 40` | تنظیم صدا | همه |
| `!list play <name>` | پخش پلی‌لیست | همه |
| `!list create <name>` | ساخت پلی‌لیست | ادمین |
| `!list add <name> <link>` | افزودن به پلی‌لیست | ادمین |
| `!api token` | توکن ورود به پنل (در پیام خصوصی) | ادمین |

## 🧩 ساختار پروژه

</div>

```
├── Dockerfile   # ساخت ایمیج
├── start.sh     # تنظیمات و اجرا
├── Sc.cs        # دستور !sc
├── assets/      # تصاویر README
└── README.md
```

<div dir="rtl">

<a name="help"></a>

## 🩺 رفع مشکل

- **دستور `!sc` شناخته نمی‌شود:** یک بار `!plugin load 0` بزنید.
- **بات وصل نمی‌شود:** بخش **Deploy Logs** را در Railway بررسی کنید.

## 🙏 قدردانی

ساخته‌شده بر پایهٔ [TS3AudioBot](https://github.com/Splamy/TS3AudioBot) اثر Splamy (مجوز OSL-3.0) و [yt-dlp](https://github.com/yt-dlp/yt-dlp).

</div>

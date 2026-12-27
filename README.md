<div align="center">

<img src="banner.svg" alt="TS3 Music Bot by Mahyar" width="100%">

**ربات موزیک TeamSpeak 3، آمادهٔ اجرا روی Railway**

![TeamSpeak](https://img.shields.io/badge/TeamSpeak-3-2580C3?style=for-the-badge&logo=teamspeak&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-ready-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Railway](https://img.shields.io/badge/Deploy-Railway-0B0D0E?style=for-the-badge&logo=railway&logoColor=white)
![SoundCloud](https://img.shields.io/badge/SoundCloud-search-FF5500?style=for-the-badge&logo=soundcloud&logoColor=white)

</div>

<div dir="rtl">

## ✨ امکانات

| | امکان |
|:---:|---|
| 📻 | پخش رادیو، استریم و لینک مستقیم |
| 🔎 | جستجو و پخش از SoundCloud با `!sc` |
| 📂 | ساخت و مدیریت پلی‌لیست |
| 🖥️ | پنل مدیریت تحت وب |
| 🛡️ | سطح دسترسی جدا برای ادمین و کاربران |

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
└── README.md
```

<div dir="rtl">

## 🩺 رفع مشکل

- **دستور `!sc` شناخته نمی‌شود:** یک بار `!plugin load 0` بزنید.
- **بات وصل نمی‌شود:** بخش **Deploy Logs** را در Railway بررسی کنید.

## 🙏 قدردانی

ساخته‌شده بر پایهٔ [TS3AudioBot](https://github.com/Splamy/TS3AudioBot) اثر Splamy (مجوز OSL-3.0) و [yt-dlp](https://github.com/yt-dlp/yt-dlp).

</div>

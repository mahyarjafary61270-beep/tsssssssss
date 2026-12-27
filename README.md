# ربات موزیک TeamSpeak 3 (TS3AudioBot)

## نصب روی Railway
1. یک ریپوی **Private** در GitHub بسازید و این ۴ فایل را در ریشهٔ آن آپلود کنید.
2. در railway.com: New Project → Deploy from GitHub repo.
3. روی سرویس راست‌کلیک → Attach Volume → مسیر `/data` (تا پلی‌لیست‌ها پاک نشوند).
4. Settings → Networking → Generate Domain (پنل وب).

متغیرهای اختیاری: `TS_ADDRESS` `ADMIN_UID` `BOT_NAME` `TS_CHANNEL` `TS_PASSWORD`
(تغییر چهار مورد آدرس، نام، کانال و رمز بعد از اولین اجرا: فایل /data/bots/default/bot.toml را حذف کنید.)

## دستورها (در چت TS)
- `!play https://stream.radiox.pro/listen/dep/radio.mp3`
- `!sc نام آهنگ`
- `!stop` `!pause` `!volume 40` `!next`
- `!list create fav` ، `!list add fav <لینک>` ، `!list play fav`
- `!api token` (در پیام خصوصی به بات): توکن ورود به پنل وب

اگر `!sc` شناخته نشد، یک بار `!plugin load 0` بزنید.

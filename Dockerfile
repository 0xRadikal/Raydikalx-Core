# استفاده از ایمیج رسمی و بسیار سبک Alpine
FROM teddysun/xray:latest

# آپدیت تایم‌زون و نصب پکیج‌های ضروری شبکه برای هندل کردن ترافیک
RUN apk update && apk add --no-cache tzdata ca-certificates

# کپی کردن فایل کانفیگ به مسیر پیش‌فرض Xray در ایمیج
COPY config.json /etc/xray/config.json

# باز کردن پورت 8080 برای دریافت ترافیک از Load Balancer سایت
EXPOSE 8080

# اجرای هسته Xray با فایل کانفیگ
CMD ["xray", "-config", "/etc/xray/config.json"]
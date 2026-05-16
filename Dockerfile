FROM teddysun/v2ray:latest

# ضبط التوقيت المحلي داخل الحاوية ليكون متوافقاً مع الجزائر
RUN ln -sf /usr/share/zoneinfo/Africa/Algiers /etc/localtime

# نسخ ملف الإعدادات إلى المسار الصحيح داخل الحاوية
COPY config.json /etc/v2ray/config.json

# فتح المنفذ الافتراضي المخصص لقوقل كلاود
EXPOSE 8080

# استبدال المنفذ داخل config.json ديناميكياً بمتغير البيئة الخاص بقوقل ثم تشغيل السيرفر
CMD sed -i "s/8080/${PORT:-8080}/g" /etc/v2ray/config.json && v2ray run -config /etc/v2ray/config.json

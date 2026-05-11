FROM ubuntu:latest

# تثبيت الخدمات الأساسية
RUN apt-get update && apt-get install -y openssh-server curl && rm -rf /var/lib/apt/lists/*

# تحميل أداة تحويل الـ WebSocket (wstunnel)
RUN curl -L https://github.com | tar xz && mv wstunnel /usr/local/bin/

# إعداد المستخدم (تأكد من مطابقة هذه البيانات في تطبيق Dark Tunnel)
# المستخدم: tstFZ2QS | كلمة المرور: 728787 (كما يظهر في صورتك)
RUN useradd -m -s /bin/bash tstFZ2QS && \
    echo 'tstFZ2QS:728787' | chpasswd && \
    adduser tstFZ2QS sudo

RUN mkdir /var/run/sshd

# تشغيل الـ SSH وتحويله لمنفذ جوجل 8080 عبر المسار /app3
# المسار /app3 هو الموجود في البايلود الخاص بك في الصورة
CMD /usr/sbin/sshd && wstunnel server --restrict-to 127.0.0.1:22 ws://0.0.0.0:8080

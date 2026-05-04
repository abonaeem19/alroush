# 🌬️ مؤسسة الروش لأعمال التكييف — الموقع الرسمي

> **المعاينة المؤقتة (Netlify):** [https://prismatic-meringue-a8cf70.netlify.app](https://prismatic-meringue-a8cf70.netlify.app)
> **النشر النهائي:** Hostinger مع PHP Admin Panel
>
> موقع Static + لوحة تحكم PHP خفيفة — بدون قاعدة بيانات (JSON-CMS)

---

## 📐 المعمارية

```
┌─────────────────────────────────────────────────────┐
│              الموقع الأمامي (Static)                  │
│   HTML + CSS + Vanilla JavaScript                    │
│   يقرأ البيانات من /data/*.json                      │
└─────────────────────────────────────────────────────┘
                        ↕ (يقرأ ويكتب)
┌─────────────────────────────────────────────────────┐
│              ملفات JSON في /data/                     │
│   settings.json · site-content.json                  │
│   services.json · projects.json                      │
└─────────────────────────────────────────────────────┘
                        ↕ (يحرر عبر)
┌─────────────────────────────────────────────────────┐
│            لوحة التحكم PHP في /admin/                 │
│   Sessions + CSRF + bcrypt + rate limit              │
└─────────────────────────────────────────────────────┘
                        ↕ (يستقبل من)
┌─────────────────────────────────────────────────────┐
│            API endpoints في /api/                     │
│   submit-service.php · submit-contact.php            │
│   upload-image.php                                    │
└─────────────────────────────────────────────────────┘
                        ↕ (يخزن في)
┌─────────────────────────────────────────────────────┐
│      رسائل وطلبات في /storage/messages/               │
│   service-requests.json · contact-messages.json      │
└─────────────────────────────────────────────────────┘
```

---

## 📁 بنية المشروع

```
alrosh-v4/
│
├── 📄 الصفحات الأمامية (HTML)
│   ├── index.html, about.html, services.html
│   ├── projects.html, contact.html, request-service.html
│   └── 404.html
│
├── 🎨 assets/
│   ├── css/  (variables.css, main.css, responsive.css)
│   ├── js/   (utils.js, main.js, header.js, footer.js,
│   │          settings.js, services.js, projects.js,
│   │          request-form.js, contact-form.js)
│   └── images/
│       ├── logo/logo.png.jpeg
│       └── uploads/    ← الصور المرفوعة من CMS
│
├── 🧩 components/  (header.html, footer.html)
│
├── 📊 data/        ← قاعدة البيانات (JSON)
│   ├── settings.json       بيانات الشركة + إحصائيات
│   ├── site-content.json   نصوص الصفحات + FAQ + Why Us
│   ├── services.json       الخدمات
│   └── projects.json       المشاريع
│
├── 🔐 admin/       ← لوحة التحكم PHP
│   ├── index.php           router
│   ├── login.php           تسجيل الدخول
│   ├── logout.php
│   ├── dashboard.php       الرئيسية مع stats
│   ├── settings.php        إعدادات الشركة
│   ├── content.php         تحرير النصوص (FAQ, Hero, ...)
│   ├── services.php        CRUD للخدمات
│   ├── projects.php        CRUD للمشاريع + رفع صور
│   ├── inbox.php           الرسائل والطلبات
│   ├── change-password.php
│   ├── config.php          الإعدادات + كلمة المرور (hash)
│   ├── inc/
│   │   ├── auth.php        مصادقة + sessions + CSRF
│   │   ├── helpers.php     قراءة/كتابة JSON
│   │   ├── header.php / footer.php / sidebar.php
│   │   └── .htaccess       (Deny all)
│   ├── assets/
│   │   ├── admin.css
│   │   └── admin.js
│   └── .htaccess
│
├── 🔌 api/         ← API endpoints
│   ├── submit-service.php   استقبال طلبات الخدمة
│   ├── submit-contact.php   استقبال رسائل التواصل
│   └── upload-image.php     رفع الصور (للأدمن)
│
├── 💾 storage/     ← التخزين الخاص (محجوب من الويب)
│   ├── messages/
│   │   ├── service-requests.json
│   │   └── contact-messages.json
│   ├── login-attempts.json   (تتبع محاولات الدخول)
│   ├── rate-limit.json       (حماية API)
│   ├── admin-password.txt    (hash بعد التغيير)
│   └── .htaccess             (Deny all)
│
├── 🛠️  ملفات الإعداد
│   ├── .htaccess             قواعد Apache
│   ├── netlify.toml          (للمعاينة فقط)
│   ├── robots.txt
│   └── sitemap.xml
│
├── 📘 الوثائق
│   ├── README.md             هذا الملف
│   ├── HOSTINGER-DEPLOY.md   دليل النشر على Hostinger
│   └── PRIVATE-INFO.md       🔒 بيانات بنكية (لا تُنشر)
│
└── 🧹 سكربتات (محلية)
    ├── preview.cmd          خادم Python محلي (الموقع فقط)
    ├── preview-php.cmd      خادم PHP محلي (الموقع + الأدمن)
    └── clean-decap.cmd      حذف ملفات Decap (لا تشغّله الآن)
```

---

## 🔐 لوحة التحكم

### الوصول
- **محلياً:** `http://localhost:8000/admin/` (بعد تشغيل `preview-php.cmd`)
- **على الإنتاج:** `https://yourdomain.sa/admin/`

### بيانات الدخول الافتراضية
```
Username: admin
Password: Alroush@2026
```

### ⚠ بعد أول دخول
1. اذهب إلى **القائمة → تغيير كلمة المرور**
2. أدخل كلمة مرور قوية جديدة (8+ حرف، حرف كبير، رقم)

### الأقسام المتاحة
| القسم | الوصف |
|------|-------|
| 🏠 الرئيسية | Dashboard مع إحصائيات + أحدث الرسائل |
| 📋 الرسائل والطلبات | Inbox مع تبويبين (طلبات / تواصل) + رد سريع |
| ⚙️ إعدادات الموقع | بيانات الشركة، التواصل، الإحصائيات، SEO |
| 📝 نصوص الصفحات | Hero, About, FAQ, Why Us، آلية العمل |
| 🛠 الخدمات | CRUD كامل (إضافة/تعديل/حذف/تفعيل) |
| 🏗 المشاريع | CRUD + رفع صور بضغط GD |
| 🔒 تغيير كلمة المرور | bcrypt hash |

### الميزات الأمنية
- ✅ Sessions آمنة (HttpOnly + SameSite Strict)
- ✅ CSRF tokens في كل النماذج
- ✅ bcrypt للـ password
- ✅ Lockout بعد 5 محاولات خاطئة (15 دقيقة)
- ✅ User-Agent fingerprint
- ✅ Rate limiting في API (5 طلبات/IP/ساعة)
- ✅ Honeypot ضد البوتات
- ✅ MIME type validation للصور
- ✅ ملفات تنفيذية ممنوعة من الرفع

---

## 📥 استقبال الرسائل (3 طبقات)

```
العميل يضغط "إرسال"
       ↓
① PHP API (/api/submit-*.php) — الأساسي
   ✓ يحفظ في /storage/messages/*.json
   ↓ (إن فشل)
② Formspree — احتياطي (إن فُعّل من الإعدادات)
   ↓ (إن فشل)
③ WhatsApp / mailto — أزرار بديلة للعميل
```

**النتيجة:** لا تضيع رسالة أبداً.

---

## 🚀 سير العمل اليومي

| تريد أن... | افعل |
|----------|------|
| **تعدّل أي محتوى** | افتح `/admin/` ← عدّل ← احفظ |
| **تعاين محلياً** | دابل-كليك على `preview-php.cmd` |
| **ترى الرسائل الجديدة** | `/admin/inbox.php` |
| **ترفع صورة لمشروع** | `/admin/projects.php` ← اختر المشروع ← ارفع |
| **تنشر التحديث** | على Hostinger: ارفع التغييرات عبر FTP/File Manager |

---

## 🌐 النشر

### للمعاينة (Netlify - مؤقت)
- `git push` → Netlify ينشر تلقائياً
- ⚠ لوحة التحكم PHP **لن تعمل** على Netlify (PHP غير مدعوم)
- النماذج لن ترسل (تستخدم WhatsApp fallback)

### للإنتاج (Hostinger - النهائي)
- راجع الدليل المفصّل: **`HOSTINGER-DEPLOY.md`**
- متطلب: PHP 8.2+ مع امتدادات gd, fileinfo, mbstring

---

## 📞 معلومات الشركة

**مؤسسة الروش لأعمال التكييف**

- الرقم الضريبي: `310633278700003`
- السجل التجاري: `3550147423`
- الهوية اللونية: `#0ea5e9` (Sky Blue)

> 🔒 البيانات البنكية في `PRIVATE-INFO.md` (لا تُنشر علناً)

---

© 2026 جميع الحقوق محفوظة

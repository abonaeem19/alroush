# 🌬️ مؤسسة الروش لأعمال التكييف — الموقع الرسمي

> موقع Static احترافي **+ لوحة تحكم خفيفة**  
> HTML + CSS + JavaScript + Decap CMS — بدون Backend، بدون قاعدة بيانات.

---

## 📑 الأدلّة

| الملف | الغرض |
|-------|-------|
| **[CMS-SETUP.md](CMS-SETUP.md)** ⭐⭐ | إعداد لوحة التحكم (خطوة بخطوة — 30 دقيقة) |
| **[GO-LIVE.md](GO-LIVE.md)** | دليل الإطلاق العام |
| **[QA-CHECKLIST.md](QA-CHECKLIST.md)** | قائمة اختبار شاملة |
| **admin/README.md** | دليل استخدام الأدمن |
| **PRIVATE-INFO.md** | 🔒 بيانات بنكية (خاصة — لا تُنشر) |
| **README.md** | هذا الملف |

---

## 🚀 البدء السريع

### ① الإعداد الأول (مرة واحدة — 30 دقيقة):
اتبع **[CMS-SETUP.md](CMS-SETUP.md)** — يرشدك خطوة بخطوة:
- رفع على GitHub
- ربط Netlify
- تفعيل Identity & Git Gateway
- دعوة نفسك كأدمن

### ② بعد الإعداد — التحديثات اليومية:
- افتح: `https://your-site.netlify.app/admin/`
- عدّل أي شيء
- اضغط Publish
- ✨ التحديث مباشر على الموقع

---

## ✅ الميزات

- ⚡ **موقع Static سريع** — لا backend، ~150KB
- 🎨 **لوحة تحكم ويب** (`/admin`) — بدون برمجة
- 📝 **تعديل سحابي** — من أي مكان بالعالم، من أي جهاز
- 🖼️ **رفع صور** — درغ آند دروب من اللوحة
- 📱 **متجاوب 100%** — جوال، تابلت، ديسكتوب
- 📧 **نماذج Formspree** — مع fallback إلى WhatsApp/البريد
- 🔄 **Fallback ذكي** لكل البيانات المفقودة
- 🌙 **RTL كامل** مع خطوط عربية
- 🔍 **SEO كامل** — OG + Schema.org + Sitemap
- 🛡️ **آمن** — Invite-only، Headers محمية، لا أسرار مكشوفة

---

## 🏗️ البنية

```
alrosh-v4/
│
├── index.html              الصفحة الرئيسية
├── about.html              من نحن
├── services.html           خدماتنا
├── projects.html           أعمالنا
├── request-service.html    طلب خدمة
├── contact.html            تواصل معنا
├── 404.html                صفحة غير موجودة
│
├── assets/
│   ├── css/
│   │   ├── variables.css   نظام الألوان والمسافات
│   │   ├── main.css        التنسيق الأساسي
│   │   └── responsive.css  تعديلات الشاشات
│   ├── js/
│   │   ├── utils.js        دوال مساعدة + validators
│   │   ├── main.js         smooth scroll + lazy images
│   │   ├── header.js       تحميل الهيدر
│   │   ├── footer.js       تحميل الفوتر
│   │   ├── settings.js     تطبيق الإعدادات الديناميكية
│   │   ├── services.js     عرض الخدمات
│   │   ├── projects.js     عرض المشاريع
│   │   ├── testimonials.js عرض آراء العملاء
│   │   ├── request-form.js نموذج طلب خدمة
│   │   └── contact-form.js نموذج التواصل
│   └── images/
│       ├── logo/           ضع شعار الشركة هنا
│       └── projects/       صور المشاريع
│
├── components/             مكونات قابلة لإعادة الاستخدام
│   ├── header.html
│   ├── footer.html
│   └── cta.html
│
├── data/                   ⭐ البيانات (عدّل من هنا)
│   ├── settings.json       معلومات الشركة + Formspree
│   ├── services.json       الخدمات
│   ├── projects.json       المشاريع
│   ├── testimonials.json   آراء العملاء
│   └── site-content.json   نصوص الصفحات
│
├── robots.txt              للـ SEO
├── sitemap.xml             خريطة الموقع
├── netlify.toml            إعدادات Netlify (أمان + cache)
├── preview.cmd             تشغيل محلي (Windows)
│
├── GO-LIVE.md              دليل الإطلاق
├── QA-CHECKLIST.md         قائمة اختبار
└── README.md               هذا الملف
```

---

## ✏️ التعديلات الشائعة

### تغيير رقم الهاتف:
`data/settings.json` → `contact.phone` و `contact.whatsapp`

### إضافة خدمة جديدة:
`data/services.json` → انسخ آخر كائن → غيّر القيم

### تغيير النصوص في الصفحة الرئيسية:
`data/site-content.json` → عدّل `hero.titleAr` و `hero.subtitleAr`

### إضافة شعار:
ضع `logo.png` في `assets/images/logo/`

### تفعيل النماذج:
راجع قسم **Formspree** في [GO-LIVE.md](GO-LIVE.md)

---

## 🔍 الأسئلة الشائعة

**ق: هل يحتاج إلى استضافة خاصة؟**  
ج: لا. Netlify مجاني تماماً لهذا الحجم. أو Hostinger كبديل.

**ق: ما الحد الأقصى للزوار مجاناً؟**  
ج: Netlify: 100GB شهرياً (~مليون زيارة). كافٍ لأي شركة.

**ق: هل أحتاج معرفة برمجة للتعديل؟**  
ج: لا. فقط JSON — نصوص بسيطة.

**ق: ماذا لو زادت الرسائل عن 50؟**  
ج: Formspree Pro بـ $10/شهر = 1000 رسالة، أو استخدم Google Forms (مجاني بلا حدود).

**ق: هل الموقع آمن؟**  
ج: نعم — لا backend، لا قاعدة بيانات، لا ثغرات. الـ headers الأمنية مضبوطة في `netlify.toml`.

**ق: كيف أضيف تتبع Google Analytics؟**  
ج: أضف كود GA4 في `<head>` كل صفحة، أو أخبرني وسأضيفه.

---

## 🎯 الحالة الحالية

| البند | الحالة |
|-------|:------:|
| البنية الأساسية | ✅ مكتمل |
| الصفحات الست + 404 | ✅ مكتمل |
| JSON ديناميكي | ✅ مكتمل |
| Responsive | ✅ مكتمل |
| SEO (Meta + OG + Schema) | ✅ مكتمل |
| Fallback للبيانات | ✅ مكتمل |
| نماذج Formspree + بدائل | ✅ مكتمل |
| Accessibility | ✅ مكتمل |
| Netlify config | ✅ مكتمل |
| التوثيق | ✅ مكتمل |

---

## 📞 الشركة

**مؤسسة الروش لأعمال التكييف**  
AL ROUSH FOR AIR CONDITIONING

- الرقم الضريبي: `310633278700003`
- السجل التجاري: `3550147423`

> 🔒 البيانات البنكية (الآيبان، اسم البنك) **لا تُنشر على الموقع العام**.  
> هي محفوظة في `PRIVATE-INFO.md` للمرجع الإداري فقط، وتُرسل للعميل في الفاتورة عند الحاجة.

---

© 2026 جميع الحقوق محفوظة

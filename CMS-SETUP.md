# 🔐 إعداد لوحة التحكم (CMS) — خطوة بخطوة

> الزمن المتوقع: **25-30 دقيقة** من البداية للنهاية.  
> بعد الإعداد، لن تحتاج للرجوع إلى هذا الدليل مجدداً.

---

## 📋 ما هي لوحة التحكم هذه؟

- واجهة ويب في `/admin` على موقعك
- تسجيل دخول ببريد وكلمة مرور
- تعديل: الخدمات، المشاريع، الآراء، بيانات الشركة، النصوص
- رفع الصور مباشرة
- أي تعديل → يظهر على الموقع خلال دقيقة

**بدون قاعدة بيانات. بدون خادم. بدون تعقيد.**

---

## 🎯 كيف تعمل؟ (فهم سريع)

```
أنت على /admin
   ↓ تعدّل خدمة
Decap CMS يحفظ التعديل في GitHub
   ↓
Netlify يكتشف التغيير
   ↓
يعيد نشر الموقع تلقائياً
   ↓
الموقع الجديد شغّال خلال دقيقة
```

**⚠ مهم:** هذا يعني أن الموقع يجب أن يكون على Netlify **عبر GitHub** — ليس drag-and-drop.

---

## 📦 المرحلة ① — رفع المشروع على GitHub

### إذا سبق ورفعته على GitHub (مثلاً في `abonaeem19/alroush`):

تخطَّ هذه المرحلة إلى المرحلة ②.

### إذا لم ترفعه بعد:

1. افتح **https://github.com/new**
2. اسم المستودع: `alroush` — **Public**
3. لا تضف README ولا أي شيء
4. اضغط **Create**

5. افتح CMD/Terminal في مجلد `alrosh-v4`:
   ```cmd
   cd C:\Users\asus2\Downloads\Projects\alrosh-v4
   git init
   git branch -M main
   git add .
   git commit -m "Initial commit with CMS"
   git remote add origin https://github.com/abonaeem19/alroush.git
   git push -u origin main
   ```

6. عندما يطلب كلمة مرور: الصق **Personal Access Token** من:
   https://github.com/settings/tokens/new → Scopes: `repo` فقط

---

## 🌐 المرحلة ② — ربط GitHub بـ Netlify

1. افتح **https://app.netlify.com**
2. **Add new site** → **Import an existing project**
3. اختر **GitHub** → اعتمد الوصول
4. اختر مستودع `alroush`
5. إعدادات البناء:
   - Branch: `main`
   - Build command: (اتركه فارغاً)
   - Publish directory: `.` (نقطة)
6. **Deploy site**

بعد 30 ثانية ستحصل على رابط مثل: `https://xxx.netlify.app`

---

## 🔑 المرحلة ③ — تفعيل Netlify Identity (المصادقة)

هذه الخطوة حرجة للسماح للأدمن بتسجيل الدخول.

1. في Netlify، افتح موقعك
2. من الشريط العلوي: **Integrations** (أو **Site configuration** → **Identity** في بعض الواجهات)
3. اضغط **Enable Identity**

### ⚙️ إعدادات Identity:

1. بعد التفعيل، انزل إلى **Registration preferences**
2. اختر: **Invite only** ← ★ مهم جداً (حتى لا يسجّل أي شخص نفسه)
3. احفظ

### إعداد Git Gateway (يربط الأدمن بـ GitHub بدون مشاركة كلمة مرورك):

1. في نفس صفحة Identity، انزل إلى **Services → Git Gateway**
2. اضغط **Enable Git Gateway**
3. انتظر 10 ثوانٍ

✅ الآن الأدمن يستطيع التعديل دون الحاجة لحساب GitHub.

---

## 👤 المرحلة ④ — دعوة المستخدم (أنت)

1. في Identity → **Invite users**
2. أدخل بريدك الإلكتروني
3. **Send**
4. افتح بريدك → ستجد دعوة من Netlify
5. اضغط الرابط → سيفتح موقعك
6. **ضع كلمة مرور قوية** واحفظها

---

## 🎉 المرحلة ⑤ — الدخول للوحة التحكم

1. افتح: `https://your-site.netlify.app/admin/`
2. اضغط **Login with Netlify Identity**
3. أدخل بريدك وكلمة المرور
4. ✅ لوحة التحكم مفتوحة

---

## 📧 المرحلة ⑥ — تفعيل استقبال الرسائل (Netlify Forms)

هذه الخطوة تضمن وصول جميع طلبات الخدمة ورسائل التواصل على بريدك.

### تفعيل الإشعارات:

1. في Netlify → موقعك → اضغط **Forms** من الشريط العلوي
2. سترى قائمتين تلقائياً (بعد أول رسالة ترسلها):
   - **service-request** — طلبات الخدمة
   - **contact-message** — رسائل التواصل

3. اضغط على **service-request**
4. **Settings & Usage** → انزل إلى **Form notifications**
5. **Add notification** → **Email notification**
6. ضع بريدك الإلكتروني → **Save**
7. **كرّر نفس الخطوات لـ contact-message**

### اختبار الإرسال:

1. افتح موقعك
2. `/request-service.html` → املأ النموذج بالكامل → أرسل
3. ✅ يجب أن:
   - تظهر رسالة "تم إرسال طلبك بنجاح"
   - بعد 30-60 ثانية تجد بريداً في إيميلك
   - تظهر الرسالة في لوحة Netlify → Forms

### الوصول للرسائل لاحقاً:

- من لوحة الأدمن: `/admin/` → اضغط **📋 الرسائل والطلبات** في الشريط العلوي
- أو مباشرة: `/admin/inbox.html`
- أو من Netlify: Forms → اختر النموذج

---

## 🎉 انتهى! الموقع الآن بلوحة تحكم كاملة

---

## 📝 كيف تستخدمها؟

### تعديل خدمة:
1. **🛠 الخدمات** (من القائمة الجانبية)
2. **قائمة الخدمات** (انقر)
3. انقر على أي خدمة لتعديلها، أو **+ Add** لإضافة جديدة
4. عدّل الحقول
5. **Publish** (أعلى اليمين)
6. انتظر 30-60 ثانية → التغيير يظهر على الموقع ✨

### تعديل بيانات الشركة:
1. **⚙️ الإعدادات العامة**
2. **بيانات الشركة والتواصل**
3. عدّل الرقم/البريد/العنوان
4. **Publish**

### رفع صورة مشروع جديد:
1. **🏗 المشاريع**
2. **+ Add**
3. عند حقل "الصورة" → اسحب صورة أو اختر من الجهاز
4. أكمل الحقول
5. **Publish**

---

## 🆘 حل المشاكل الشائعة

### ❌ "Not authorized" عند الدخول
- تأكد أن Identity مفعّل في Netlify
- تأكد أنك قبلت دعوة البريد
- جرّب إعادة تعيين كلمة المرور

### ❌ التعديلات لا تظهر على الموقع
- افتح **Deploys** في Netlify
- تأكد من وجود deploy جديد مكتمل ✅
- امسح cache المتصفح (Ctrl+Shift+R)

### ❌ "Git Gateway not configured"
- ارجع للمرحلة ③ — تأكد من تفعيل Git Gateway

### ❌ "Failed to load config.yml"
- تأكد أن الملف في `admin/config.yml`
- افحص YAML syntax (لا تعبث بالمسافات)

### ❌ الصور لا ترفع
- Git Gateway يحتاج صلاحيات كاملة على الريبو
- جرّب Re-enable Git Gateway

---

## ✅ قائمة تحقق نهائية

- [ ] المشروع على GitHub
- [ ] Netlify متصل بالريبو (Git-based deploy)
- [ ] Identity مفعّل وعلى "Invite only"
- [ ] Git Gateway مفعّل
- [ ] دعوتي وصلت وأعددت كلمة مرور
- [ ] دخلت `/admin/` ونجحت
- [ ] جربت تعديل خدمة ← ظهر التعديل على الموقع
- [ ] **Netlify Forms** — فعّلت Email notifications لكلا النموذجين
- [ ] جربت إرسال طلب خدمة تجريبي ← وصل بريد

---

## 💰 التكلفة

- **Netlify** (Free plan):
  - 100GB bandwidth/شهر
  - 300 build minutes/شهر  
  - غير محدود للمواقع
- **Netlify Identity** (Free tier):
  - حتى 5 مستخدمين admin مجاناً
- **Git Gateway** — مجاني مع Netlify

**إجمالي: 0 ريال/شهر** ✨

---

## 🔒 نصائح أمنية

1. **Invite only** دائماً (لا تسمح بالتسجيل المفتوح)
2. كلمة مرور قوية للأدمن
3. لا تشارك رابط الدعوة
4. فعّل 2FA في GitHub و Netlify
5. راجع **Identity → Users** شهرياً واحذف أي حساب غير معروف

---

## 📚 روابط مفيدة

- Decap CMS Docs: https://decapcms.org/docs/intro/
- Netlify Identity: https://docs.netlify.com/security/secure-access-to-sites/identity/
- Git Gateway: https://docs.netlify.com/security/secure-access-to-sites/git-gateway/

---

© 2026 — مؤسسة الروش

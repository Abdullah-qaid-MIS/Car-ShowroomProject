<h1 align="center">
  🏎️ نظام إدارة معرض السيارات<br>
  (Car Showroom Management System)
</h1>

<p align="center">
  <img src="assets/images/preview.png" alt="Auto Car Banner" width="100%" style="border-radius: 10px;">
</p>

<p align="center">
  <b>نظام ويب إداري متكامل ومتقدم لإدارة معارض السيارات </b><br>
  Advanced Comprehensive Web Management System for Car Showrooms.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white" alt="HTML5">
  <img src="https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white" alt="CSS3">
  <img src="https://img.shields.io/badge/JavaScript-ES6%2B-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black" alt="JS">
  <img src="https://img.shields.io/badge/UI%2FUX-Glassmorphism-purple?style=for-the-badge" alt="Glassmorphism">
</p>

---

## 📌 نبذة عن المشروع | Overview

**معرض الفخامة (Luxury Showroom)** هو نظام ويب إداري متكامل مصمم بأحدث تقنيات الويب ليقدم **حلولاً رقمية شاملة** لإدارة معارض السيارات بكفاءة عالية. 
تم بناء نظام الويب هذا بأسلوب عصري يعتمد على تأثيرات **Glassmorphism** ليوفر واجهة مستخدم (UI) سلسة تدعم الوضعين الداكن والفاتح، مما يمنح أصحاب المعارض السيطرة الكاملة على الأسطول، العقود، بيانات العملاء، الموردين، والتقارير المالية بكل سهولة ودقة.

---

## ✨ المميزات الرئيسية | Main Features

### 🛡️ لوحة التحكم الإدارية (Admin Dashboard):
* **إدارة أسطول السيارات:** إضافة، تعديل، حذف، وتغيير حالة السيارات في المخزون (متاحة، محجوزة، مباعة).
* **إدارة العمليات والعقود:** تسجيل المعاملات المالية (شراء/بيع)، استخراج الفواتير، وعقود المبيعات.
* **إدارة العملاء والموردين:** قاعدة بيانات متكاملة لتسجيل وتتبع حسابات العملاء والموردين بدقة عالية.
* **تقارير وإحصائيات شمولية:** لوحة قيادة (Dashboard) تفاعلية تعرض المبيعات والمؤشرات الرئيسية (KPIs) بمخططات بيانية دقيقة.
* **واجهة مستخدم متقدمة:** تصميم متجاوب (Responsive) بنسبة 100% مع الشاشات المختلفة، ويدعم التبديل السلس بين الوضع الليلي والنهاري (Dark/Light Mode).
* **نظام إشعارات ذكي:** تنبيهات فورية وتنبيهات تأكيدية لكل إجراء داخل النظام.

---

## 📂 هيكلية المشروع | Directory Structure

```files
Car-ShowroomProject/
├── api/                      # ملفات الربط الخلفية وقواعد البيانات
│   └── db.php                # الاتصال بقاعدة البيانات
├── assets/                   # مجلد الملفات المساعدة (صور، خطوط، أيقونات)
│   ├── css/                  # ملفات التنسيق الأساسية
│   ├── fonts/                # خطوط جوجل (مثل Tajawal)
│   ├── fontawesome/          # أيقونات النظام
│   └── images/               # صور النظام ومرفقاته
├── index.html                # البوابة الرئيسية للوحة التحكم الإدارية
├── dashboard_template.html   # قالب عرض لوحة القيادة والمخزون
├── login.html                # صفحة تسجيل دخول الأدمن المؤمّنة
├── style.css                 # ملف التنسيق الأساسي للنظام (Glassmorphism)
├── theme.js                  # سكربت التحكم بالمظهر (داكن/فاتح)
├── lang.js                   # سكربت الترجمة ودعم تعدد اللغات
└── car_showroom.sql          # مخطط قاعدة البيانات الشامل
```

---

## 🚀 طريقة التشغيل والتركيب | Installation & Setup

### 1️⃣ المتطلبات الأساسية (Prerequisites):
* متصفح حديث (Chrome, Safari, Edge).
* لا يشترط وجود خادم محلي لتشغيل الواجهات، ولكن يُفضل استخدام **XAMPP** لمعالجة قواعد البيانات لاحقاً.

### 2️⃣ خطوات التركيب:
1. قم باستنساخ المستودع (Clone) إلى جهازك:
   ```bash
   git clone https://github.com/Abdullah-qaid-MIS/Car-ShowroomProject.git
   ```
2. لتشغيل الواجهات مباشرة، يمكنك فتح ملف `login.html` أو `index.html` في متصفحك.
3. لتجهيز قاعدة البيانات: قم باستيراد (Import) ملف `car_showroom.sql` داخل phpMyAdmin وإنشاء قاعدة البيانات الخاصة بالمشروع.

---

## ⚖️ حقوق الملكية الفكرية | Copyright & License

> [!WARNING]
> **جميع الحقوق محفوظة © 2026 لـ Abdullah qaid**

هذا النظام محمي بموجب قوانين حقوق الملكية الفكرية. يُمنع منعاً باتاً:
- ❌ **النسخ أو إعادة النشر** لأي جزء من الكود البرمجي دون إذن مسبق.
- ❌ **التعديل أو التطوير** على النظام بغرض إعادة بيعه أو توزيعه.
- ❌ **السرقة الفكرية** أو استخدام النظام لأغراض تجارية دون الحصول على ترخيص رسمي من المطور.

أي انتهاك لهذه الحقوق يعرض صاحبه للمساءلة القانونية. للإستفسار أو طلب ترخيص، يرجى التواصل مع المطور مباشرة عبر الرقم: **00967773773712** (واتساب أو اتصال).

---

<p align="center">
  <img src="https://img.shields.io/badge/Copyright-All%20Rights%20Reserved-red?style=for-the-badge&logo=adguard&logoColor=white" alt="Copyright">
  <br><br>
  تم التطوير بشغف وحماية بواسطة <b>Abdullah qaid</b> 🚀
</p>

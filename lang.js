const arToEn = {
    "تأكيد الإجراء": "Confirm Action",
    "تأكيد": "Confirm",
    "إلغاء": "Cancel",
    "تنبيه": "Alert",
    "موافق": "OK",
    "تأكيد تسجيل الخروج": "Confirm Logout",
    "هل أنت متأكد من رغبتك في تسجيل الخروج من النظام؟": "Are you sure you want to log out?",
    "خروج": "Logout",
    "معرض سيارات": "Car Showroom",
    "لوحة التحكم": "Dashboard",
    "المخزون (السيارات)": "Inventory",
    "إدارة المبيعات": "Sales",
    "إدارة المشتريات": "Purchases",
    "طلباتي": "My Bookings",
    "إدارة الموردين": "Suppliers",
    "إدارة العملاء": "Clients",
    "إدارة الموظفين": "Employees",
    "المالية": "Financials",
    "التقارير": "Reports",
    "الصلاحيات": "Permissions",
    "الإعدادات": "Settings",
    "تسجيل الخروج": "Logout",
    "رجوع": "Back",
    "تقدم": "Forward",
    "الرئيسية": "Home",
    "التنبيهات": "Notifications",
    "لا توجد تنبيهات جديدة": "No new notifications",
    "مدير المعرض": "Manager",
    "نظرة عامة": "Overview",
    "السيارات المباعة": "Sold Cars",
    "المخزون المتوفر": "Available Cars",
    "إجمالي العملاء": "Total Clients",
    "عدد الموردين": "Total Suppliers",
    "إجمالي المبيعات": "Total Sales",
    "إجمالي المشتريات": "Total Purchases",
    "ر.س": "SAR",
    "طلبات الشراء المعلقة": "Pending Purchases",
    "صورة السيارة": "Car Image",
    "العميل": "Client",
    "رقم الهاتف": "Phone Number",
    "السيارة": "Car",
    "رقم اللوحة": "Plate Number",
    "التاريخ": "Date",
    "الإجراءات": "Actions",
    "إضافة سيارة للمخزون": "Add Car",
    "الماركة": "Brand",
    "الطراز / الفئة": "Model / Class",
    "سنة الصنع": "Year",
    "اللون": "Color",
    "حالة السيارة": "Condition",
    "جديدة": "New",
    "مستخدمة": "Used",
    "العداد (كم)": "Mileage (km)",
    "رقم الشاسيه": "Chassis Number",
    "نوع البائع": "Seller Type",
    "مورد (شركة/مكتب)": "Supplier (Company/Office)",
    "عميل (فرد/شراء مباشر)": "Client (Individual)",
    "اسم البائع": "Seller Name",
    "تاريخ الشراء": "Purchase Date",
    "نوع الدفع": "Payment Type",
    "كاش": "Cash",
    "تحويل بنكي": "Bank Transfer",
    "آجل": "Credit",
    "سعر الشراء": "Purchase Price",
    "سعر البيع المقترح": "Suggested Price",
    "السيارة للإيجار": "For Rent",
    "حفظ في المخزون": "Save",
    "مخزون السيارات": "Cars Inventory",
    "إضافة سيارة": "Add Car",
    "رصيد النقد (كاش)": "Cash Balance",
    "رصيد البنك": "Bank Balance",
    "صافي الربح / الرصيد الإجمالي": "Net Profit / Total Balance",
    "إضافة عميل": "Add Client",
    "الأسم بالكامل": "Full Name",
    "رقم الجوال": "Mobile Number",
    "رقم الهوية / السجل التجاري": "ID / CR Number",
    "العنوان (المدينة)": "Address (City)",
    "مرفقات (صورة الهوية / السجل)": "Attachments",
    "حفظ العميل": "Save Client",
    "حفظ العقد وأرشفته": "Save Contract",
    "تصدير PDF": "Export PDF",
    "طباعة": "Print",
    "عقد بيع سيارة": "Sale Contract",
    "قائمة الموردين": "Suppliers List",
    "إضافة مورد جديد": "Add Supplier",
    "اسم المورد": "Supplier Name",
    "نوع المورد": "Supplier Type",
    "قائمة العملاء": "Clients List",
    "ابحث عن عميل (الاسم، الجوال، الهوية)...": "Search client...",
    "ابحث عن مورد (الاسم، الشركة، الجوال)...": "Search supplier...",
    "اسم العميل": "Client Name",
    "تغيير المظهر": "Theme",
    "البحث عن سيارة، عميل، أو عقد بيع...": "Search...",
    "تغيير اللغة": "Language"
};

let currentLang = localStorage.getItem('lang') || 'ar';
let originalTexts = new Map(); // Store original AR texts

function toggleLanguage() {
    currentLang = currentLang === 'ar' ? 'en' : 'ar';
    localStorage.setItem('lang', currentLang);
    applyLanguage();
}

function applyLanguage() {
    const root = document.documentElement;
    const langBtn = document.querySelector('#lang-toggle-btn');

    if (currentLang === 'en') {
        root.dir = 'ltr';
        root.lang = 'en';
        document.body.classList.add('ltr-mode');
        if (langBtn) langBtn.innerHTML = 'AR';
        translateToEn();
    } else {
        root.dir = 'rtl';
        root.lang = 'ar';
        document.body.classList.remove('ltr-mode');
        if (langBtn) langBtn.innerHTML = 'EN';
        translateToAr();
    }
}

function translateNode(node) {
    if (node.nodeType === Node.TEXT_NODE) {
        let rawText = node.nodeValue;
        let normalizedText = rawText.trim().replace(/\s+/g, ' ');
        if (normalizedText) {
            if (currentLang === 'en' && arToEn[normalizedText]) {
                if (node._origText === undefined) node._origText = rawText;
                node.nodeValue = arToEn[normalizedText];
            } else if (currentLang === 'ar' && node._origText !== undefined) {
                node.nodeValue = node._origText;
            }
        }
    } else if (node.nodeType === Node.ELEMENT_NODE) {
        if (node.tagName === 'SCRIPT' || node.tagName === 'STYLE') return;

        // Translate placeholders
        if (node.placeholder) {
            let pTextRaw = node.placeholder;
            let pText = pTextRaw.trim().replace(/\s+/g, ' ');
            if (currentLang === 'en' && arToEn[pText]) {
                if (node._origPlaceholder === undefined) node._origPlaceholder = pTextRaw;
                node.placeholder = arToEn[pText];
            } else if (currentLang === 'ar' && node._origPlaceholder !== undefined) {
                node.placeholder = node._origPlaceholder;
            }
        }

        // Translate titles
        if (node.title) {
            let tTextRaw = node.title;
            let tText = tTextRaw.trim().replace(/\s+/g, ' ');
            if (currentLang === 'en' && arToEn[tText]) {
                if (node._origTitle === undefined) node._origTitle = tTextRaw;
                node.title = arToEn[tText];
            } else if (currentLang === 'ar' && node._origTitle !== undefined) {
                node.title = node._origTitle;
            }
        }

        node.childNodes.forEach(translateNode);
    }
}

function translateToEn() {
    translateNode(document.body);
}

function translateToAr() {
    translateNode(document.body);
}

// Observe DOM mutations to translate newly added elements (like dynamically loaded tables)
const observer = new MutationObserver((mutations) => {
    if (currentLang === 'en') {
        mutations.forEach(mutation => {
            mutation.addedNodes.forEach(node => {
                translateNode(node);
            });
        });
    }
});

document.addEventListener('DOMContentLoaded', () => {
    applyLanguage();
    observer.observe(document.body, { childList: true, subtree: true });
});

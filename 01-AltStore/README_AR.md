# 01 — AltStore (النسخة المعرّبة — الإصدار v1.0.0)

نسخة معرّبة بالكامل من تطبيق **AltStore** (متجر التطبيقات البديل مفتوح المصدر لنظام iOS)، مُعدّة للبناء المستقل وإنتاج ملف `IPA` غير موقّع جاهز للتوقيع اليدوي والتثبيت على iPhone عبر **متجر همة**.

## معلومات المشروع والمصدر الأصلي
- **المستودع المصدري الأصلي:** https://github.com/altstoreio/AltStore
- **الفرع المعتمد:** `marketplace` (الإصدار المصدري `2.3.12` — Build `87`)
- **معرّف Commit المصدري:** `56854e66fef2eac32dad88dcbad1dc131d430e60` (بتاريخ `2026-07-14`)
- **الترخيص الأصلي:** GNU Affero General Public License v3.0 ([`LICENSE`](LICENSE)) — يسمح بالتعديل وإعادة التوزيع مع الالتزام بشروط AGPLv3.
- **ترخيص خط Cairo:** SIL Open Font License 1.1 (`AltStore/Resources/Fonts/OFL.txt`).
- **معرّف الحزمة (Bundle ID):** `io.altstore.AltStore` (امتداد الأداة المصغّرة: `io.altstore.AltStore.AltWidget`، امتداد المتجر: `io.altstore.AltStore.AltMarketplace`).
- **أدنى إصدار iOS مدعوم:** `iOS 17.4`.

## أبرز المزايا المُضافة في هذه النسخة
1. **تعريب كامل بنسبة 100% (`721/721` مفتاح):**
   - تعريب جميع ملفات String Catalogs الثمانية (`.xcstrings`) داخل التطبيق الرئيسي، والنواة (`AltStoreCore`)، وشاشات الإعدادات، والمصادقة، والمصادر، والواجهة الرئيسية، وودجت الشاشة الرئيسية (`AltWidget`).
   - إضافة ملفات `ar.lproj/InfoPlist.strings` و`en.lproj/InfoPlist.strings` لتعريب أذونات النظام (الشبكة المحلية، Face ID، البلوتوث، المكتبة، إلخ).
2. **اللغة العربية كلغة افتراضية مع التبديل إلى الإنجليزية:**
   - يبدأ التطبيق تلقائياً باللغة العربية (`ar`) عند التشغيل الأول مع الإبقاء على اللغات الأصلية (`en` و`ja` و`pt-BR`).
   - أُضيف زر الكرة الأرضية في شريط الإعدادات لتبديل اللغة بسهولة بين **العربية** و**English**.
3. **دعم اتجاه اليمين إلى اليسار (RTL):**
   - ضبط `semanticContentAttribute` تلقائياً حسب اللغة النشطة.
   - معالجة محاذاة النصوص (`.natural`)، واستبدال الأيقونات الاتجاهية (`chevron.forward.circle`)، وضبط أصول أيقونات `Back` و`Next` لتتقلب تلقائياً مع RTL.
4. **خط Cairo العربي:**
   - تضمين الأوزان الثابتة الأربعة (`Regular`, `Medium`, `SemiBold`, `Bold`) وتطبيقها على شريط التنقل والتبويبات وأزرار الشريط عند تفعيل العربية، مع الحفاظ على خطوط Apple الافتراضية عند التبديل إلى الإنجليزية.
5. **إدارة اعتماديات نظيفة ومستقلة:**
   - توفير سكربت [`Scripts/fetch_dependencies.sh`](Scripts/fetch_dependencies.sh) لجلب التبعيات الستة المثبّتة (`Roxas`, `AltSign`, `MarkdownAttributedString`, `libimobiledevice`, `libplist`, `libusbmuxd`) بنفس Commit المصدر الأصلي، مع مساحة عمل مستقلة لـ iOS (`AltStore-iOS.xcworkspace`).

## ملاحظات تقنية وصلاحيات مهمة
- الفرع المصدري `marketplace` يمثل إصدار **AltStore PAL** ويحمل في `AltStore.entitlements` صلاحيات خاصة بـ Apple (`com.apple.developer.marketplace.app-installation` و`iCloud` و`App Groups`). عند التوقيع اليدوي عبر **متجر همة** بشهادة شخصية، قد يقوم أداة التوقيع بإزالة الصلاحيات المحصورة بـ Apple تلقائياً وتغيير معرّف الحزمة حسب الشهادة؛ أما تشغيل بعض خصائص السوق الأوروبي (`MarketplaceKit`) أو `iCloud CloudKit` فيتطلب صلاحيات Apple الرسمية المرتبطة بها.
- لا يحتوي المستودع على أي شهادات توقيع أو ملفات `.mobileprovision` أو مفاتيح سرية.

## التشغيل والبناء
راجع [`BUILD.md`](BUILD.md) لتفاصيل البناء على macOS/Xcode أو عبر GitHub Actions، ومجلد [`Releases/`](Releases/) لتحميل ملف الـ IPA المبني والتحقق من بصمة `SHA-256`.

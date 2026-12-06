# صدى · كلمات الأناشيد

كلمات الأناشيد صحيحةً ومشكّلةً في مكانٍ واحد، جاهزة للعرض حين تجتمعون لتنشدوا معاً. أي زائر يقدر يقترح أنشودة، والمسؤولين بيراجعوها قبل ما تظهر.

- الموقع: صفحة واحدة `index.html` منشورة على GitHub Pages.
- البيانات: Supabase (الخطة المجانية). الإعدادات في `config.js`.
- إعداد قاعدة البيانات: `schema.sql` ثم `seed.sql` في SQL Editor.
- إضافة مسؤول: اعمل المستخدم من Authentication ثم
  `insert into public.admins (user_id) select id from auth.users where email = 'EMAIL';`

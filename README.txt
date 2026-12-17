SPSS QUEST 3.1 — Gmail / Google нэвтрэлт + зочны горим

ОДОО БАЙГАА БОЛОМЖ
- Зочноор үргэлжлүүлэх: бүртгэлгүй ашиглана. Явц зөвхөн тухайн browser/device-д хадгалагдана.
- Google/Gmail-ээр нэвтрэх: Supabase + Google OAuth тохируулсны дараа ажиллана.
- Google хэрэглэгчийн XP болон дуусгасан хичээл cloud мэдээллийн санд хадгалагдана.
- Хуучин ягаан/нил ягаан загвар, хичээл, дадлага, сорил хэвээр.

ЖИНХЭНЭ GOOGLE НЭВТРЭЛТИЙГ ИДЭВХЖҮҮЛЭХ
1. https://supabase.com дээр шинэ project үүсгэнэ.
2. Supabase Dashboard → SQL Editor руу орж supabase_schema.sql файлын бүх SQL-ийг ажиллуулна.
3. Authentication → Providers → Google хэсэгт Google provider-ийг идэвхжүүлнэ.
4. Google Cloud Console дээр OAuth Client ID үүсгэнэ. Authorized redirect URI-д Supabase Dashboard-ийн Google provider хэсэгт заасан Callback URL-ийг яг хуулж оруулна.
5. Supabase Authentication → URL Configuration хэсэгт таны вебсайтын URL болон localhost хөгжүүлэлтийн URL-ийг Site URL / Redirect URLs-д нэмнэ.
6. Supabase Project Settings → API хэсгээс Project URL болон anon/public key-г хуулна.
7. index.html файлыг текст засварлагчаар нээгээд дараах мөрүүдийг өөрийн утгаар солино:
   const SUPABASE_URL = "YOUR_SUPABASE_PROJECT_URL";
   const SUPABASE_ANON_KEY = "YOUR_SUPABASE_ANON_PUBLIC_KEY";
8. Файлыг Vercel/Netlify зэрэг HTTPS hosting-д байршуулж, тухайн domain-оо Supabase Redirect URLs-д нэмнэ.

АНХААР
- Энэ ZIP нь Google нэвтрэлтийн UI болон Supabase холболтын кодтой. Таны Google OAuth Client ID/secret, Supabase project URL/key-гүйгээр бодит Google нэвтрэлтийг идэвхжүүлэх боломжгүй.
- Supabase-д зөвхөн anon/public key-г browser кодод ашиглана. service_role key-г хэзээ ч index.html-д бүү хий.
- Багшийн dashboard болон бодит олон хэрэглэгчийн leaderboard одоогоор зөвхөн загвар хэвээр.
- Зочны явц localStorage-д, нэвтэрсэн хэрэглэгчийн XP ба хичээлийн ахиц Supabase-д хадгалагдана.

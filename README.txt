# CTEV Brace Reminder + Supabase

## Isi paket
- `index.html` — website responsif dengan login/daftar, jadwal, checklist, catatan, kontrol, dan riwayat.
- `supabase-schema.sql` — tabel database dan Row Level Security (RLS).

## Langkah setup Supabase
1. Buat project baru di https://supabase.com/
2. Buka **SQL Editor** > **New query**.
3. Salin seluruh isi `supabase-schema.sql`, lalu tekan **Run**.
4. Buka **Project Settings** > **API** (atau **Data API** pada dashboard baru).
5. Salin **Project URL** dan **anon/public key**.
6. Buka `index.html` dengan editor kode. Cari:
   - `https://YOUR_PROJECT_ID.supabase.co`
   - `YOUR_SUPABASE_ANON_KEY`
7. Ganti dengan Project URL dan anon/public key milik project Anda.
8. Jangan pernah memasukkan `service_role` key ke file HTML atau frontend.
9. Hosting folder ini melalui HTTPS (misalnya Netlify, Vercel, atau hosting sendiri).
10. Buka website, daftar akun, lalu login.

## Pengaturan Auth
- Supabase Dashboard > Authentication > URL Configuration.
- Atur Site URL ke domain website setelah deploy.
- Tambahkan domain deploy ke Redirect URLs bila diperlukan.
- Jika konfirmasi email aktif, pengguna perlu membuka email verifikasi sebelum login.

## Keamanan
RLS aktif di seluruh tabel. Kebijakan hanya mengizinkan pengguna terautentikasi membaca dan mengubah baris dengan `user_id` miliknya. Jangan menonaktifkan RLS untuk tabel ini.

## Catatan alarm iPhone
Website ini memeriksa jadwal ketika halaman sedang aktif/terbuka. JavaScript di browser tidak dapat menjamin alarm lokal berjalan jika Safari ditutup atau iOS menangguhkan halaman. Untuk pengingat yang andal saat aplikasi tertutup, perlu layanan push notification dan service worker/PWA yang dikonfigurasi dengan benar; dukungan web push iOS memerlukan web app ditambahkan ke Home Screen.

## Catatan klinis
Aplikasi hanya alat pengingat dan pencatatan. Durasi serta jadwal pemakaian brace harus mengikuti instruksi dokter/klinik CTEV.

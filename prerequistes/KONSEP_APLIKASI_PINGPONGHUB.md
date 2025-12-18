# Konsep Aplikasi PingpongHub

Aplikasi komunitas pemain tenis meja/pingpong yang menghubungkan pemain, venue, dan turnamen dalam satu platform terintegrasi.

---

## Navigasi Utama

Aplikasi memiliki 5 menu utama di bottom navigation:

| Menu | Icon | Fungsi |
|------|------|--------|
| **Beranda** | House | Dashboard utama, aktivitas teman, quick actions |
| **Cari** | Magnifying Glass | Pencarian lawan, venue, turnamen |
| **Main** | Ping Pong (center) | Aksi bermain, matchmaking |
| **Chat** | Chat Circle | Pesan dengan pemain lain |
| **Profil** | User | Profil pribadi, statistik, pengaturan |

---

## Fitur Lengkap

### 🏠 Beranda (Home)
- Greeting personalized (Selamat Pagi/Siang/Sore)
- Profile summary card (Level, Rating MR, Win Rate, XP Progress)
- Quick action buttons:
  - **Cari Lawan** - Matchmaking Cepat
  - **Scan QR** - Check-in / Match
- Hub menu: Turnamen, Venue, Peringkat, Toko
- Aktivitas Teman (feed sosial)
- Notifikasi bell dengan badge

### 👤 Profil Pengguna
- Foto profil + Badge level (LVL 12, etc.)
- Username, tanggal bergabung
- Style tags (Shakehand, Offensive, Penhold, Defensive)
- Statistik ringkas: Rating MR, Win Rate, Peringkat lokal
- Statistik Detail: Total Pertandingan, Win/Lose chart, Streak
- Koleksi Lencana (achievements)
- Riwayat Pertandingan Mini

### 🔍 Cari Lawan
- Radar visual dengan animasi pencarian
- Filter: Jarak maksimal (1-50 km), Rentang Skill MR
- Hasil pencarian dengan: Foto, Nama, MR, Jarak, Style tags, Status
- Tombol undang bertanding

### 🏓 Konfirmasi Pertandingan
- VS Card (kedua pemain)
- Jenis: Ranked Match / Friendly Match
- Jumlah Set: Best of 3/5/7
- Sistem Skor: ITTF Standard (11) / Old School (21)

### 📊 Riwayat Pertandingan
- Stats: Total Main, Win Rate, Streak
- Filter: Semua, Ranked, Friendly, Turnamen
- Timeline grouped by month dengan MR change

### 🏢 Venue/PTM

#### Detail PTM
- Gallery foto venue
- Info: Nama, Status, Rating, Jarak, Alamat
- Fasilitas: AC, Parkir, Kantin, WiFi, Toilet, Musholla, Locker
- Jam Operasional
- Ulasan Pengguna
- Harga + Tombol Booking Meja + Chat

#### Daftar Anggota PTM
- Stats: Total Anggota, Rata-rata MR
- Search + Filter (Pengurus, Top Rated, Online)
- Member list dengan MR + Level

### 🏠 Host Meja
- Upload foto lokasi
- Detail: Nama, Alamat, Tipe (Indoor/Outdoor), Jumlah Meja
- Fasilitas (multi-select)
- Jadwal & Ketersediaan (hari + jam)
- Privasi: Publik / Hanya Teman / Privat
- Undang Teman

### 🏆 Turnamen

#### Buat Kompetisi
- Banner upload
- Nama + Deskripsi & Peraturan
- Format: Gugur (Knockout), Setengah Kompetisi, Round Robin
- Kategori: Tunggal, Ganda, U-17, Veteran 45+
- Waktu & Lokasi
- Biaya Pendaftaran
- Toggle: Publikasikan ke Leaderboard

#### Bracket Generator
- Format: Sistem Gugur / Kompetisi Penuh
- Peserta: Jumlah Slot, Impor CSV, Manual entry
- Opsi: Perebutan Juara 3, Acak Posisi

---

## Sistem Pendukung

| Sistem | Deskripsi |
|--------|-----------|
| **Rating MR** | Match Rating numerik, naik/turun per ranked match |
| **Level & XP** | Progression system dengan XP bar |
| **Lencana** | Achievement badges (locked/unlocked) |
| **Head-to-Head** | Rekam jejak vs lawan tertentu (H2H: 4-2) |
| **Style Tags** | Shakehand/Penhold + Offensive/Defensive/All-Round |

---

## Strategi Monetisasi

### 💎 Langganan Premium "PingpongHub Pro"

| Paket | Harga |
|-------|-------|
| Bulanan | Rp 49.000/bulan |
| Tahunan | Rp 399.000/tahun (hemat 32%) |

**Fitur Premium:**
- Tanpa iklan
- Statistik advanced
- Filter matchmaking tanpa batas
- Akses prioritas turnamen premium
- Badge "Pro Member"

### 🏟️ Booking Venue
- Komisi booking: 5-10% per transaksi
- Featured venue: Rp 500.000-1.000.000/bulan

### 🏆 Turnamen & Event
- Platform fee: 5-10% per peserta
- Fitur turnamen premium: Rp 100.000-500.000/event

### 🛒 Marketplace Toko
- Komisi penjualan: 5-15% per transaksi
- Featured product: Rp 25.000-100.000/bulan
- Produk: Bet, bola, karet, aksesoris, jersey

### 🎮 In-App Purchases
| Item | Harga |
|------|-------|
| Boost profil | Rp 10.000-25.000/minggu |
| Custom badge/avatar frame | Rp 15.000-50.000 |
| Scout report lawan | Rp 5.000/report |

### 📢 Advertising
- Banner ads (non-premium users)
- Sponsored recommendations
- Push notification ads (limited)

### 💼 B2B Services
- API untuk pengelola venue
- White-label tournament system
- Corporate membership packages

---

## Target Pengguna

1. **Pemain Rekreasional** - Main santai, cari lawan & venue
2. **Pemain Kompetitif** - Tracking progress, naik peringkat
3. **Pengurus PTM/Venue** - Kelola venue, attract members
4. **Organizer Turnamen** - Buat dan kelola kompetisi
5. **Komunitas Pingpong** - Networking antar pemain

---

## Tech Stack Rekomendasi

### Mobile App
- Framework: React Native (Expo)
- UI: Custom components + Tailwind/NativeWind

### Backend
- API: NestJS / Next.js API Routes
- Database: Supabase
- Real-time: Socket.io (live scoring)
- Auth: JWT + OAuth (Google/Apple)

### Infrastructure
- Cloud: Supabase / AWS
- Payment: Midtrans / Xendit
- Maps: Google Maps API
- Push: Firebase Cloud Messaging

---

> **Dokumen ini dibuat berdasarkan analisis 22 halaman referensi UI/UX dari folder `stitch_pingponghub_uiux`.**

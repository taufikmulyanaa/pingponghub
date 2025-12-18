# MVP PingpongHub

Minimum Viable Product untuk aplikasi komunitas tenis meja.

---

## 🎯 Tujuan MVP

Memvalidasi konsep dasar aplikasi dengan fitur inti yang memungkinkan:
1. Pemain membuat profil dan tracking statistik
2. Mencari dan menantang lawan
3. Mencatat hasil pertandingan
4. Menemukan venue/PTM terdekat

---

## ✅ Fitur MVP (Phase 1)

### 1. Autentikasi
- [ ] Registrasi dengan email/password
- [ ] Login dengan email/password
- [ ] Login dengan Google OAuth
- [ ] Lupa password

### 2. Profil Pengguna
- [ ] Buat profil (nama, foto, lokasi)
- [ ] Pilih gaya bermain (Shakehand/Penhold)
- [ ] Lihat statistik dasar (Total Main, Win Rate)
- [ ] Edit profil

### 3. Sistem Rating
- [ ] Rating MR awal (default 1000)
- [ ] Update rating setelah ranked match
- [ ] Level berdasarkan XP

### 4. Cari Lawan
- [ ] List pemain sekitar (berdasarkan lokasi)
- [ ] Filter berdasarkan jarak
- [ ] Filter berdasarkan range MR
- [ ] Kirim tantangan bermain

### 5. Pertandingan
- [ ] Terima/tolak tantangan
- [ ] Pilih jenis match (Ranked/Friendly)
- [ ] Pilih jumlah set (3/5/7)
- [ ] Input skor manual per set
- [ ] Konfirmasi hasil (kedua pemain)

### 6. Riwayat Pertandingan
- [ ] List pertandingan sebelumnya
- [ ] Detail skor per set
- [ ] Perubahan MR per match

### 7. Venue/PTM (Readonly)
- [ ] List venue terdekat
- [ ] Detail venue (nama, alamat, fasilitas, jam operasional)
- [ ] Lihat di peta

### 8. Chat Dasar
- [ ] Chat 1-on-1 antar pemain
- [ ] Notifikasi chat baru

---

## ❌ Fitur Ditunda (Phase 2+)

| Fitur | Alasan Ditunda |
|-------|----------------|
| Booking venue | Butuh integrasi payment gateway |
| Turnamen | Kompleksitas bracket system |
| Toko/Marketplace | Butuh vendor onboarding |
| Host meja | Fitur advanced |
| Live scoring | Butuh real-time infrastructure |
| Langganan premium | Fokus growth dulu |
| Lencana/Badges | Nice-to-have |
| Aktivitas feed | Fitur sosial tambahan |

---

## 📱 Halaman MVP

```
├── Auth
│   ├── Login
│   ├── Register
│   └── Forgot Password
├── Main (Tab Navigation)
│   ├── Beranda
│   │   ├── Profile Summary Card
│   │   ├── Tantangan Masuk
│   │   └── Quick Stats
│   ├── Cari
│   │   ├── List Pemain
│   │   ├── Filter (Jarak, MR)
│   │   └── Profil Pemain → Tantang
│   ├── Main (Center)
│   │   ├── Match Setup
│   │   └── Input Skor
│   ├── Chat
│   │   ├── List Conversations
│   │   └── Chat Room
│   └── Profil
│       ├── My Profile
│       ├── Stats & History
│       ├── Venue Terdekat
│       └── Settings
└── Detail Pages
    ├── Profil Pemain Lain
    ├── Detail Pertandingan
    └── Detail Venue
```

---

## 🗄️ Database Schema MVP

### Users
```sql
- id (UUID)
- email (string, unique)
- password_hash (string)
- name (string)
- avatar_url (string, nullable)
- location_lat (decimal)
- location_lng (decimal)
- city (string)
- play_style (enum: SHAKEHAND, PENHOLD)
- rating_mr (integer, default 1000)
- level (integer, default 1)
- xp (integer, default 0)
- created_at (timestamp)
- updated_at (timestamp)
```

### Matches
```sql
- id (UUID)
- player1_id (FK → Users)
- player2_id (FK → Users)
- type (enum: RANKED, FRIENDLY)
- status (enum: PENDING, ACCEPTED, COMPLETED, CANCELLED)
- best_of (integer: 3, 5, 7)
- winner_id (FK → Users, nullable)
- player1_rating_change (integer)
- player2_rating_change (integer)
- created_at (timestamp)
- completed_at (timestamp, nullable)
```

### Match_Sets
```sql
- id (UUID)
- match_id (FK → Matches)
- set_number (integer)
- player1_score (integer)
- player2_score (integer)
```

### Challenges
```sql
- id (UUID)
- challenger_id (FK → Users)
- challenged_id (FK → Users)
- match_type (enum: RANKED, FRIENDLY)
- best_of (integer)
- status (enum: PENDING, ACCEPTED, DECLINED, EXPIRED)
- message (string, nullable)
- created_at (timestamp)
- expires_at (timestamp)
```

### Venues
```sql
- id (UUID)
- name (string)
- address (string)
- city (string)
- lat (decimal)
- lng (decimal)
- phone (string, nullable)
- facilities (json array)
- opening_hours (json)
- is_verified (boolean)
- created_at (timestamp)
```

### Messages
```sql
- id (UUID)
- sender_id (FK → Users)
- receiver_id (FK → Users)
- content (string)
- is_read (boolean, default false)
- created_at (timestamp)
```

---

## 🛠️ Tech Stack MVP

### Mobile App
- **Framework**: React Native (Expo)
- **Language**: TypeScript
- **State**: Zustand
- **Navigation**: Expo Router
- **Maps**: react-native-maps
- **HTTP**: Axios
- **Local Storage**: Expo Secure Store / AsyncStorage

### Backend
- **Framework**: NestJS
- **Database**: PostgreSQL
- **ORM**: Prisma
- **Auth**: JWT + Passport
- **API Docs**: Swagger

### Infrastructure
- **Database**: Supabase
- **Storage**: Supabase Storage (avatar)
- **Hosting**: Railway / Render

---

## 📅 Timeline MVP (8 Minggu)

| Minggu | Deliverable |
|--------|-------------|
| 1-2 | Setup project, Auth, Database schema |
| 3-4 | User profile, Rating system |
| 5-6 | Cari lawan, Challenge system, Match recording |
| 7 | Chat, Venue list, Polish UI |
| 8 | Testing, Bug fixes, Soft launch |

---

## 📊 Success Metrics MVP

| Metric | Target |
|--------|--------|
| User registrations | 500 dalam 1 bulan pertama |
| Daily Active Users | 50 DAU |
| Matches recorded | 100 matches/minggu |
| Retention D7 | > 30% |

---

## 💰 Monetisasi MVP

**Tidak ada monetisasi di MVP** - fokus pada:
1. User acquisition
2. Product-market fit validation
3. Collect feedback

Monetisasi dimulai di Phase 2 setelah:
- 1000+ registered users
- Validated engagement metrics

---

> **Timeline estimasi**: 8 minggu development untuk MVP ready.

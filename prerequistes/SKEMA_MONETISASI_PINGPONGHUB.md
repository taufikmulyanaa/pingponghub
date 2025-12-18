# Skema Monetisasi PingpongHub

Dokumen lengkap strategi monetisasi aplikasi PingpongHub.

---

## 📊 Overview Revenue Streams

```
┌─────────────────────────────────────────────────────────┐
│                    REVENUE STREAMS                       │
├─────────────────┬─────────────────┬─────────────────────┤
│   SUBSCRIPTION  │   TRANSACTION   │    ADVERTISING      │
│   (Recurring)   │   (Per-action)  │    (Impression)     │
├─────────────────┼─────────────────┼─────────────────────┤
│ • Premium Pro   │ • Booking Venue │ • Banner Ads        │
│ • PTM Business  │ • Turnamen Fee  │ • Sponsored Content │
│                 │ • Marketplace   │ • Push Ads          │
│                 │ • In-App Items  │                     │
└─────────────────┴─────────────────┴─────────────────────┘
```

---

## 1. 💎 Langganan Premium

### PingpongHub Pro (B2C)

| Paket | Harga | Billing |
|-------|-------|---------|
| **Bulanan** | Rp 49.000 | Per bulan |
| **Tahunan** | Rp 399.000 | Per tahun (hemat 32%) |
| **Trial** | Gratis | 7 hari |

**Fitur Premium:**
| Fitur | Free | Pro |
|-------|------|-----|
| Iklan | ✅ Ada | ❌ Tanpa iklan |
| Statistik dasar | ✅ | ✅ |
| Statistik advanced | ❌ | ✅ Grafik, trend, analisis |
| Filter matchmaking | 3x/hari | ♾️ Unlimited |
| Scout report lawan | ❌ | ✅ 5 report/bulan |
| Badge Pro Member | ❌ | ✅ |
| Prioritas turnamen | ❌ | ✅ Early access |
| Tema eksklusif | ❌ | ✅ Dark, custom colors |

**Proyeksi Revenue:**
```
Target: 5% conversion rate dari total users
1000 users → 50 Pro subscribers
50 x Rp 49.000 = Rp 2.450.000/bulan
```

---

### PingpongHub Business (B2B)

| Paket | Harga | Target |
|-------|-------|--------|
| **PTM Basic** | Rp 199.000/bulan | PTM kecil (1-3 meja) |
| **PTM Pro** | Rp 499.000/bulan | PTM medium (4-10 meja) |
| **PTM Enterprise** | Custom | PTM besar, chain |

**Fitur Business:**
| Fitur | Basic | Pro | Enterprise |
|-------|-------|-----|------------|
| Listing venue | ✅ | ✅ | ✅ |
| Booking online | ✅ | ✅ | ✅ |
| Dashboard analytics | Basic | Advanced | Full |
| Featured listing | ❌ | ✅ 1x/bulan | ✅ Unlimited |
| Member management | ❌ | ✅ | ✅ |
| Tournament hosting | ❌ | ✅ 2/bulan | ✅ Unlimited |
| API access | ❌ | ❌ | ✅ |
| Dedicated support | ❌ | ❌ | ✅ |

---

## 2. 🏟️ Transaksi Booking Venue

### Struktur Komisi

| Nilai Booking | Komisi | Contoh |
|---------------|--------|--------|
| < Rp 100.000 | 10% | Rp 35.000 → Rp 3.500 |
| Rp 100.000 - 500.000 | 8% | Rp 200.000 → Rp 16.000 |
| > Rp 500.000 | 5% | Rp 1.000.000 → Rp 50.000 |

**Payment Flow:**
```
User bayar → PingpongHub → Venue
     ↓
 Full amount    Potong komisi    Amount - komisi
```

**Proyeksi Revenue:**
```
100 bookings/hari x Rp 50.000 avg x 8% = Rp 400.000/hari
Rp 400.000 x 30 hari = Rp 12.000.000/bulan
```

---

## 3. 🏆 Turnamen & Event

### Fee Structure

| Layanan | Harga |
|---------|-------|
| Platform fee pendaftaran | 10% per peserta |
| Bracket generator (free tier) | Gratis (max 16 peserta) |
| Bracket generator (premium) | Rp 50.000 (unlimited peserta) |
| Live scoring integration | Rp 100.000/turnamen |
| Featured tournament listing | Rp 250.000/event |
| Custom branding | Rp 500.000/event |

**Contoh Kalkulasi:**
```
Turnamen 64 peserta x Rp 100.000 biaya daftar
= Rp 6.400.000 total pendaftaran
= Rp 640.000 platform fee (10%)
```

---

## 4. 🛒 Marketplace Toko

### Komisi Penjualan

| Kategori | Komisi |
|----------|--------|
| Bet/Blade | 8% |
| Karet/Rubber | 8% |
| Bola | 10% |
| Aksesoris | 12% |
| Jersey/Apparel | 15% |

### Seller Packages

| Paket | Harga | Benefit |
|-------|-------|---------|
| **Basic Seller** | Gratis | 10 listing, komisi standar |
| **Pro Seller** | Rp 99.000/bulan | Unlimited listing, -2% komisi |
| **Featured Seller** | Rp 299.000/bulan | Pro + Featured badge + Priority |

---

## 5. 🎮 In-App Purchases

### Virtual Items

| Item | Harga | Durasi |
|------|-------|--------|
| Profile Boost | Rp 15.000 | 24 jam |
| Profile Boost Pack | Rp 50.000 | 7 hari |
| Scout Report | Rp 5.000 | 1 report |
| Scout Report Pack | Rp 35.000 | 10 reports |

### Customization

| Item | Harga | Tipe |
|------|-------|------|
| Avatar Frame (Basic) | Rp 15.000 | Permanent |
| Avatar Frame (Premium) | Rp 35.000 | Permanent |
| Profile Theme | Rp 25.000 | Permanent |
| Custom Badge | Rp 20.000 | Permanent |
| Name Color | Rp 10.000 | 30 hari |

### Coins System (Optional)

| Coins | Harga | Bonus |
|-------|-------|-------|
| 100 Coins | Rp 15.000 | - |
| 500 Coins | Rp 65.000 | +8% |
| 1000 Coins | Rp 120.000 | +20% |
| 5000 Coins | Rp 500.000 | +40% |

---

## 6. 📢 Advertising

### Ad Placements

| Placement | Format | Harga (CPM) |
|-----------|--------|-------------|
| Home Banner | 320x50 | Rp 15.000 |
| Interstitial | Fullscreen | Rp 50.000 |
| Native Feed | In-feed card | Rp 25.000 |
| Push Notification | Text + image | Rp 100.000 |

### Sponsored Content

| Content | Harga |
|---------|-------|
| Sponsored Venue (Top 3) | Rp 500.000/minggu |
| Sponsored Player Profile | Rp 100.000/minggu |
| Sponsored Tournament | Rp 750.000/event |
| Sponsored Post (Feed) | Rp 250.000/post |

---

## 7. 💼 B2B Services

### API Access

| Tier | Harga | Limit |
|------|-------|-------|
| Basic API | Rp 500.000/bulan | 10,000 calls/bulan |
| Pro API | Rp 1.500.000/bulan | 100,000 calls/bulan |
| Enterprise API | Custom | Unlimited |

### White-Label Solutions

| Service | Harga |
|---------|-------|
| Tournament System | Rp 5.000.000 setup + Rp 500.000/bulan |
| Venue Booking System | Rp 3.000.000 setup + Rp 300.000/bulan |
| Full Platform Clone | Negotiable (Rp 50.000.000+) |

### Corporate Packages

| Package | Harga | Includes |
|---------|-------|----------|
| Corporate Basic | Rp 2.000.000/tahun | 50 employee accounts |
| Corporate Pro | Rp 5.000.000/tahun | 200 accounts + tournament hosting |

---

## 📈 Revenue Projection

### Year 1 Target (Conservative)

| Stream | Monthly | Annual |
|--------|---------|--------|
| Premium Subscriptions | Rp 5.000.000 | Rp 60.000.000 |
| Booking Commissions | Rp 10.000.000 | Rp 120.000.000 |
| Tournament Fees | Rp 3.000.000 | Rp 36.000.000 |
| Marketplace | Rp 2.000.000 | Rp 24.000.000 |
| In-App Purchases | Rp 1.500.000 | Rp 18.000.000 |
| Advertising | Rp 3.000.000 | Rp 36.000.000 |
| **TOTAL** | **Rp 24.500.000** | **Rp 294.000.000** |

### Year 1 Target (Optimistic)

| Stream | Monthly | Annual |
|--------|---------|--------|
| Premium Subscriptions | Rp 15.000.000 | Rp 180.000.000 |
| Booking Commissions | Rp 30.000.000 | Rp 360.000.000 |
| Tournament Fees | Rp 10.000.000 | Rp 120.000.000 |
| Marketplace | Rp 8.000.000 | Rp 96.000.000 |
| In-App Purchases | Rp 5.000.000 | Rp 60.000.000 |
| Advertising | Rp 10.000.000 | Rp 120.000.000 |
| **TOTAL** | **Rp 78.000.000** | **Rp 936.000.000** |

---

## 🚀 Monetization Roadmap

### Phase 1 (MVP - Month 1-3)
- ❌ Tidak ada monetisasi
- Fokus: User acquisition, product-market fit

### Phase 2 (Month 4-6)
- ✅ Premium subscription soft launch
- ✅ Basic advertising

### Phase 3 (Month 7-9)
- ✅ Booking venue + commission
- ✅ In-app purchases
- ✅ PTM Business subscriptions

### Phase 4 (Month 10-12)
- ✅ Tournament platform fees
- ✅ Marketplace launch
- ✅ B2B services

---

## 💳 Payment Integration

### Recommended Payment Gateways (Indonesia)

| Gateway | Keunggulan |
|---------|------------|
| **Midtrans** | Most popular, easy integration |
| **Xendit** | Developer-friendly, ewallet focus |
| **DOKU** | Local expertise |
| **Stripe** | International ready |

### Supported Methods

| Metode | Fee |
|--------|-----|
| Bank Transfer (VA) | Rp 4.000/transaksi |
| Credit Card | 2.9% + Rp 2.000 |
| GoPay | 2% |
| OVO | 2% |
| ShopeePay | 1.5% |
| QRIS | 0.7% |

---

> **Note**: Semua harga dapat disesuaikan berdasarkan market research dan feedback pengguna.

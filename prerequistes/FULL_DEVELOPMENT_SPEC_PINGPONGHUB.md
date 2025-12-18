# PingpongHub - Full Development Specification

Dokumentasi teknis lengkap untuk pengembangan aplikasi PingpongHub versi penuh.

---

## 📋 Daftar Isi

1. [System Architecture](#system-architecture)
2. [Tech Stack](#tech-stack)
3. [Database Schema](#database-schema)
4. [API Endpoints](#api-endpoints)
5. [Feature Modules](#feature-modules)
6. [Mobile App Structure](#mobile-app-structure)
7. [Real-time Features](#real-time-features)
8. [Security](#security)
9. [Development Timeline](#development-timeline)

---

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         CLIENTS                                  │
├─────────────────────┬─────────────────────┬─────────────────────┤
│    Mobile App       │    Admin Panel      │    Venue Dashboard  │
│   (React Native)    │    (Next.js)        │    (Next.js)        │
└─────────┬───────────┴─────────┬───────────┴─────────┬───────────┘
          │                     │                     │
          ▼                     ▼                     ▼
┌─────────────────────────────────────────────────────────────────┐
│                      API GATEWAY                                 │
│                     (NestJS + JWT)                               │
└─────────────────────────────┬───────────────────────────────────┘
                              │
          ┌───────────────────┼───────────────────┐
          ▼                   ▼                   ▼
┌─────────────────┐ ┌─────────────────┐ ┌─────────────────┐
│   REST API      │ │   WebSocket     │ │   File Upload   │
│   (NestJS)      │ │   (Socket.io)   │ │   (Multer)      │
└────────┬────────┘ └────────┬────────┘ └────────┬────────┘
         │                   │                   │
         ▼                   ▼                   ▼
┌─────────────────────────────────────────────────────────────────┐
│                      DATA LAYER                                  │
├──────────────┬──────────────┬──────────────┬────────────────────┤
│  PostgreSQL  │    Redis     │   Supabase   │   Elasticsearch    │
│  (Primary)   │   (Cache)    │   (Storage)  │   (Search)         │
└──────────────┴──────────────┴──────────────┴────────────────────┘
```

---

## 🛠️ Tech Stack

### Frontend - Mobile App
| Component | Technology |
|-----------|------------|
| Framework | React Native (Expo) |
| Language | TypeScript |
| State Management | Zustand |
| Navigation | Expo Router |
| UI Components | Custom Widgets / React Native Paper |
| Forms | React Hook Form |
| Maps | react-native-maps |
| Charts | react-native-chart-kit |
| Animations | React Native Reanimated |
| HTTP Client | Axios |
| Local Storage | Expo Secure Store / MMKV |
| WebSocket | socket.io-client |

### Frontend - Web (Admin/Venue)
| Component | Technology |
|-----------|------------|
| Framework | Next.js 14 (App Router) |
| Styling | Tailwind CSS |
| Components | shadcn/ui |
| State | Zustand + React Query |
| Charts | Recharts |
| Tables | TanStack Table |

### Backend
| Component | Technology |
|-----------|------------|
| Framework | NestJS 10 |
| Language | TypeScript 5 |
| ORM | Prisma 5 |
| Validation | class-validator |
| Documentation | Swagger/OpenAPI |
| Testing | Jest + Supertest |

### Database & Storage
| Component | Technology |
|-----------|------------|
| Primary DB | PostgreSQL 15 |
| Cache | Redis 7 |
| File Storage | Supabase Storage |
| Search | Elasticsearch 8 (optional) |

### Infrastructure
| Component | Technology |
|-----------|------------|
| Hosting | Railway / Render |
| Database | Supabase |
| CDN | Cloudflare |
| CI/CD | GitHub Actions |
| Monitoring | Sentry |
| Analytics | Mixpanel / PostHog |

### External Services
| Service | Provider |
|---------|----------|
| Push Notifications | Firebase Cloud Messaging |
| Payment Gateway | Midtrans |
| Maps | Google Maps API |
| Email | Resend / SendGrid |
| SMS OTP | Twilio / Fazpass |

---

## 🗄️ Database Schema

### Core Tables

```prisma
// ========== USER MANAGEMENT ==========

model User {
  id              String    @id @default(uuid())
  email           String    @unique
  phone           String?   @unique
  passwordHash    String?
  googleId        String?   @unique
  appleId         String?   @unique
  
  // Profile
  name            String
  username        String    @unique
  avatarUrl       String?
  bio             String?
  dateOfBirth     DateTime?
  gender          Gender?
  
  // Location
  city            String?
  province        String?
  latitude        Decimal?
  longitude       Decimal?
  
  // Playing Style
  gripStyle       GripStyle   @default(SHAKEHAND)
  playStyle       PlayStyle   @default(ALLROUND)
  dominantHand    Hand        @default(RIGHT)
  
  // Stats
  ratingMR        Int         @default(1000)
  level           Int         @default(1)
  xp              Int         @default(0)
  totalMatches    Int         @default(0)
  wins            Int         @default(0)
  losses          Int         @default(0)
  currentStreak   Int         @default(0)
  bestStreak      Int         @default(0)
  
  // Status
  isVerified      Boolean     @default(false)
  isPremium       Boolean     @default(false)
  premiumUntil    DateTime?
  isOnline        Boolean     @default(false)
  lastActiveAt    DateTime?
  
  // Timestamps
  createdAt       DateTime    @default(now())
  updatedAt       DateTime    @updatedAt
  
  // Relations
  sentMatches       Match[]       @relation("Player1")
  receivedMatches   Match[]       @relation("Player2")
  wonMatches        Match[]       @relation("Winner")
  sentChallenges    Challenge[]   @relation("Challenger")
  receivedChallenges Challenge[]  @relation("Challenged")
  badges            UserBadge[]
  friends           Friendship[]  @relation("User")
  friendOf          Friendship[]  @relation("Friend")
  sentMessages      Message[]     @relation("Sender")
  receivedMessages  Message[]     @relation("Receiver")
  notifications     Notification[]
  venueReviews      VenueReview[]
  ownedVenues       Venue[]       @relation("Owner")
  hostedTables      HomeTable[]
  tournamentEntries TournamentEntry[]
  orders            Order[]
  transactions      Transaction[]
  devices           UserDevice[]
}

enum Gender {
  MALE
  FEMALE
  OTHER
}

enum GripStyle {
  SHAKEHAND
  PENHOLD
  SEEMILLER
}

enum PlayStyle {
  OFFENSIVE
  DEFENSIVE
  ALLROUND
}

enum Hand {
  LEFT
  RIGHT
}

// ========== MATCHES ==========

model Match {
  id              String      @id @default(uuid())
  player1Id       String
  player2Id       String
  winnerId        String?
  
  type            MatchType   @default(RANKED)
  status          MatchStatus @default(PENDING)
  bestOf          Int         @default(5)
  scoreSystem     ScoreSystem @default(ITTF_11)
  
  player1RatingBefore   Int?
  player2RatingBefore   Int?
  player1RatingChange   Int?
  player2RatingChange   Int?
  
  venueId         String?
  tournamentId    String?
  roundNumber     Int?
  
  startedAt       DateTime?
  completedAt     DateTime?
  createdAt       DateTime    @default(now())
  
  // Relations
  player1         User        @relation("Player1", fields: [player1Id], references: [id])
  player2         User        @relation("Player2", fields: [player2Id], references: [id])
  winner          User?       @relation("Winner", fields: [winnerId], references: [id])
  sets            MatchSet[]
  venue           Venue?      @relation(fields: [venueId], references: [id])
  tournament      Tournament? @relation(fields: [tournamentId], references: [id])
}

enum MatchType {
  RANKED
  FRIENDLY
  TOURNAMENT
}

enum MatchStatus {
  PENDING
  PLAYER1_CONFIRMED
  PLAYER2_CONFIRMED
  IN_PROGRESS
  COMPLETED
  CANCELLED
  DISPUTED
}

enum ScoreSystem {
  ITTF_11
  OLD_21
}

model MatchSet {
  id              String    @id @default(uuid())
  matchId         String
  setNumber       Int
  player1Score    Int       @default(0)
  player2Score    Int       @default(0)
  winnerId        String?
  
  match           Match     @relation(fields: [matchId], references: [id])
  
  @@unique([matchId, setNumber])
}

// ========== CHALLENGES ==========

model Challenge {
  id              String          @id @default(uuid())
  challengerId    String
  challengedId    String
  
  matchType       MatchType       @default(RANKED)
  bestOf          Int             @default(5)
  message         String?
  
  status          ChallengeStatus @default(PENDING)
  respondedAt     DateTime?
  expiresAt       DateTime
  
  createdAt       DateTime        @default(now())
  
  challenger      User            @relation("Challenger", fields: [challengerId], references: [id])
  challenged      User            @relation("Challenged", fields: [challengedId], references: [id])
}

enum ChallengeStatus {
  PENDING
  ACCEPTED
  DECLINED
  EXPIRED
  CANCELLED
}

// ========== VENUES ==========

model Venue {
  id              String    @id @default(uuid())
  ownerId         String?
  
  name            String
  slug            String    @unique
  description     String?
  address         String
  city            String
  province        String
  postalCode      String?
  latitude        Decimal
  longitude       Decimal
  phone           String?
  email           String?
  website         String?
  
  tableCount      Int       @default(1)
  pricePerHour    Decimal
  
  facilities      Json      // ["AC", "PARKING", "WIFI", "CANTEEN", etc.]
  openingHours    Json      // { "monday": { "open": "08:00", "close": "22:00" }, ... }
  images          String[]
  
  isVerified      Boolean   @default(false)
  isActive        Boolean   @default(true)
  
  rating          Decimal   @default(0)
  reviewCount     Int       @default(0)
  
  createdAt       DateTime  @default(now())
  updatedAt       DateTime  @updatedAt
  
  owner           User?     @relation("Owner", fields: [ownerId], references: [id])
  reviews         VenueReview[]
  bookings        VenueBooking[]
  matches         Match[]
  tournaments     Tournament[]
  members         VenueMember[]
}

model VenueReview {
  id              String    @id @default(uuid())
  venueId         String
  userId          String
  
  rating          Int       // 1-5
  comment         String?
  images          String[]
  
  createdAt       DateTime  @default(now())
  
  venue           Venue     @relation(fields: [venueId], references: [id])
  user            User      @relation(fields: [userId], references: [id])
}

model VenueBooking {
  id              String        @id @default(uuid())
  venueId         String
  userId          String
  
  tableNumber     Int?
  date            DateTime
  startTime       String        // "14:00"
  endTime         String        // "16:00"
  duration        Int           // in minutes
  
  totalPrice      Decimal
  status          BookingStatus @default(PENDING)
  
  paymentMethod   String?
  paymentId       String?
  paidAt          DateTime?
  
  notes           String?
  
  createdAt       DateTime      @default(now())
  
  venue           Venue         @relation(fields: [venueId], references: [id])
}

enum BookingStatus {
  PENDING
  CONFIRMED
  CANCELLED
  COMPLETED
  NO_SHOW
}

model VenueMember {
  id              String      @id @default(uuid())
  venueId         String
  userId          String
  
  role            VenueRole   @default(MEMBER)
  joinedAt        DateTime    @default(now())
  
  venue           Venue       @relation(fields: [venueId], references: [id])
  
  @@unique([venueId, userId])
}

enum VenueRole {
  OWNER
  ADMIN
  MEMBER
}

// ========== HOME TABLES ==========

model HomeTable {
  id              String        @id @default(uuid())
  ownerId         String
  
  name            String
  description     String?
  address         String
  city            String
  latitude        Decimal
  longitude       Decimal
  
  locationType    LocationType  @default(INDOOR)
  tableCount      Int           @default(1)
  tableStandard   String?       // "ITTF", "Standard", etc.
  
  facilities      Json          // ["AC", "PARKING", etc.]
  availability    Json          // { "monday": true, "tuesday": false, ... }
  openTime        String?       // "09:00"
  closeTime       String?       // "21:00"
  
  privacy         TablePrivacy  @default(PUBLIC)
  
  images          String[]
  isActive        Boolean       @default(true)
  
  createdAt       DateTime      @default(now())
  updatedAt       DateTime      @updatedAt
  
  owner           User          @relation(fields: [ownerId], references: [id])
  invitations     TableInvite[]
}

enum LocationType {
  INDOOR
  OUTDOOR
  SEMI_OUTDOOR
}

enum TablePrivacy {
  PUBLIC
  FRIENDS_ONLY
  PRIVATE
}

model TableInvite {
  id              String    @id @default(uuid())
  tableId         String
  invitedUserId   String
  
  status          InviteStatus @default(PENDING)
  
  createdAt       DateTime  @default(now())
  
  table           HomeTable @relation(fields: [tableId], references: [id])
}

enum InviteStatus {
  PENDING
  ACCEPTED
  DECLINED
}

// ========== TOURNAMENTS ==========

model Tournament {
  id              String            @id @default(uuid())
  organizerId     String
  venueId         String?
  
  name            String
  slug            String            @unique
  description     String?
  rules           String?
  bannerUrl       String?
  
  format          TournamentFormat  @default(SINGLE_ELIMINATION)
  category        TournamentCategory @default(OPEN)
  maxParticipants Int
  currentParticipants Int           @default(0)
  
  registrationFee Decimal?
  prizePool       Decimal?
  
  registrationStart DateTime
  registrationEnd   DateTime
  startDate         DateTime
  endDate           DateTime?
  
  status          TournamentStatus  @default(DRAFT)
  isRanked        Boolean           @default(true)
  hasThirdPlace   Boolean           @default(false)
  
  createdAt       DateTime          @default(now())
  updatedAt       DateTime          @updatedAt
  
  venue           Venue?            @relation(fields: [venueId], references: [id])
  entries         TournamentEntry[]
  matches         Match[]
  brackets        TournamentBracket[]
}

enum TournamentFormat {
  SINGLE_ELIMINATION
  DOUBLE_ELIMINATION
  ROUND_ROBIN
  GROUP_STAGE
}

enum TournamentCategory {
  OPEN
  MALE
  FEMALE
  DOUBLES
  MIXED_DOUBLES
  U17
  U21
  VETERAN_40
  VETERAN_50
}

enum TournamentStatus {
  DRAFT
  REGISTRATION_OPEN
  REGISTRATION_CLOSED
  IN_PROGRESS
  COMPLETED
  CANCELLED
}

model TournamentEntry {
  id              String            @id @default(uuid())
  tournamentId    String
  userId          String
  
  seedNumber      Int?
  status          EntryStatus       @default(PENDING)
  paidAt          DateTime?
  
  createdAt       DateTime          @default(now())
  
  tournament      Tournament        @relation(fields: [tournamentId], references: [id])
  user            User              @relation(fields: [userId], references: [id])
  
  @@unique([tournamentId, userId])
}

enum EntryStatus {
  PENDING
  CONFIRMED
  CHECKED_IN
  ELIMINATED
  WINNER
}

model TournamentBracket {
  id              String    @id @default(uuid())
  tournamentId    String
  
  round           Int
  position        Int
  player1Id       String?
  player2Id       String?
  winnerId        String?
  matchId         String?
  
  tournament      Tournament @relation(fields: [tournamentId], references: [id])
  
  @@unique([tournamentId, round, position])
}

// ========== SOCIAL ==========

model Friendship {
  id              String            @id @default(uuid())
  userId          String
  friendId        String
  
  status          FriendshipStatus  @default(PENDING)
  
  createdAt       DateTime          @default(now())
  acceptedAt      DateTime?
  
  user            User              @relation("User", fields: [userId], references: [id])
  friend          User              @relation("Friend", fields: [friendId], references: [id])
  
  @@unique([userId, friendId])
}

enum FriendshipStatus {
  PENDING
  ACCEPTED
  BLOCKED
}

model Message {
  id              String    @id @default(uuid())
  senderId        String
  receiverId      String
  
  content         String
  imageUrl        String?
  
  isRead          Boolean   @default(false)
  readAt          DateTime?
  
  createdAt       DateTime  @default(now())
  
  sender          User      @relation("Sender", fields: [senderId], references: [id])
  receiver        User      @relation("Receiver", fields: [receiverId], references: [id])
}

model Notification {
  id              String            @id @default(uuid())
  userId          String
  
  type            NotificationType
  title           String
  body            String
  data            Json?
  
  isRead          Boolean           @default(false)
  readAt          DateTime?
  
  createdAt       DateTime          @default(now())
  
  user            User              @relation(fields: [userId], references: [id])
}

enum NotificationType {
  CHALLENGE_RECEIVED
  CHALLENGE_ACCEPTED
  CHALLENGE_DECLINED
  MATCH_REMINDER
  MATCH_RESULT
  FRIEND_REQUEST
  FRIEND_ACCEPTED
  TOURNAMENT_REMINDER
  TOURNAMENT_MATCH
  BOOKING_CONFIRMED
  LEVEL_UP
  BADGE_EARNED
  SYSTEM
}

// ========== BADGES ==========

model Badge {
  id              String    @id @default(uuid())
  code            String    @unique
  name            String
  description     String
  iconUrl         String
  category        BadgeCategory
  requirement     Json      // { "type": "wins", "value": 50 }
  xpReward        Int       @default(0)
  
  users           UserBadge[]
}

enum BadgeCategory {
  COMPETITION
  PERFORMANCE
  SOCIAL
  SPECIAL
}

model UserBadge {
  id              String    @id @default(uuid())
  userId          String
  badgeId         String
  
  earnedAt        DateTime  @default(now())
  
  user            User      @relation(fields: [userId], references: [id])
  badge           Badge     @relation(fields: [badgeId], references: [id])
  
  @@unique([userId, badgeId])
}

// ========== MARKETPLACE ==========

model Product {
  id              String          @id @default(uuid())
  sellerId        String
  
  name            String
  slug            String          @unique
  description     String
  category        ProductCategory
  brand           String?
  
  price           Decimal
  discountPrice   Decimal?
  stock           Int             @default(0)
  
  images          String[]
  specifications  Json?
  
  isActive        Boolean         @default(true)
  isFeatured      Boolean         @default(false)
  
  rating          Decimal         @default(0)
  reviewCount     Int             @default(0)
  soldCount       Int             @default(0)
  
  createdAt       DateTime        @default(now())
  updatedAt       DateTime        @updatedAt
  
  orderItems      OrderItem[]
  reviews         ProductReview[]
}

enum ProductCategory {
  BLADE
  RUBBER
  BALL
  ACCESSORY
  APPAREL
  TABLE
  NET
  OTHER
}

model ProductReview {
  id              String    @id @default(uuid())
  productId       String
  userId          String
  
  rating          Int
  comment         String?
  images          String[]
  
  createdAt       DateTime  @default(now())
  
  product         Product   @relation(fields: [productId], references: [id])
}

model Order {
  id              String        @id @default(uuid())
  userId          String
  
  status          OrderStatus   @default(PENDING)
  
  subtotal        Decimal
  shippingCost    Decimal       @default(0)
  discount        Decimal       @default(0)
  total           Decimal
  
  shippingAddress Json
  shippingMethod  String?
  trackingNumber  String?
  
  notes           String?
  
  paidAt          DateTime?
  shippedAt       DateTime?
  completedAt     DateTime?
  
  createdAt       DateTime      @default(now())
  updatedAt       DateTime      @updatedAt
  
  user            User          @relation(fields: [userId], references: [id])
  items           OrderItem[]
  transaction     Transaction?
}

enum OrderStatus {
  PENDING
  PAID
  PROCESSING
  SHIPPED
  DELIVERED
  COMPLETED
  CANCELLED
  REFUNDED
}

model OrderItem {
  id              String    @id @default(uuid())
  orderId         String
  productId       String
  
  quantity        Int
  price           Decimal
  
  order           Order     @relation(fields: [orderId], references: [id])
  product         Product   @relation(fields: [productId], references: [id])
}

// ========== TRANSACTIONS ==========

model Transaction {
  id              String            @id @default(uuid())
  userId          String
  
  type            TransactionType
  amount          Decimal
  fee             Decimal           @default(0)
  
  status          TransactionStatus @default(PENDING)
  
  paymentMethod   String?
  paymentGateway  String?           // "midtrans", "xendit", etc.
  externalId      String?           // Gateway transaction ID
  
  description     String?
  metadata        Json?
  
  // References
  orderId         String?           @unique
  bookingId       String?
  tournamentEntryId String?
  subscriptionId  String?
  
  createdAt       DateTime          @default(now())
  updatedAt       DateTime          @updatedAt
  
  user            User              @relation(fields: [userId], references: [id])
  order           Order?            @relation(fields: [orderId], references: [id])
}

enum TransactionType {
  SUBSCRIPTION
  BOOKING
  TOURNAMENT
  MARKETPLACE
  TOP_UP
  WITHDRAWAL
}

enum TransactionStatus {
  PENDING
  PROCESSING
  SUCCESS
  FAILED
  REFUNDED
  EXPIRED
}

// ========== USER DEVICES ==========

model UserDevice {
  id              String    @id @default(uuid())
  userId          String
  
  deviceId        String
  platform        String    // "ios", "android"
  fcmToken        String?
  
  appVersion      String?
  osVersion       String?
  deviceModel     String?
  
  lastActiveAt    DateTime  @default(now())
  createdAt       DateTime  @default(now())
  
  user            User      @relation(fields: [userId], references: [id])
  
  @@unique([userId, deviceId])
}
```

---

## 🔌 API Endpoints

### Authentication
```
POST   /auth/register              # Register with email
POST   /auth/login                 # Login with email
POST   /auth/google                # Login with Google
POST   /auth/apple                 # Login with Apple
POST   /auth/refresh               # Refresh token
POST   /auth/forgot-password       # Request password reset
POST   /auth/reset-password        # Reset password
POST   /auth/verify-email          # Verify email
POST   /auth/logout                # Logout
```

### Users
```
GET    /users/me                   # Get current user
PATCH  /users/me                   # Update profile
DELETE /users/me                   # Delete account
GET    /users/me/stats             # Get detailed stats
GET    /users/me/badges            # Get badges
GET    /users/:id                  # Get user by ID
GET    /users/:id/stats            # Get user stats
GET    /users/:id/matches          # Get user matches
GET    /users/search               # Search users
GET    /users/nearby               # Get nearby users
GET    /users/leaderboard          # Get leaderboard
```

### Friends
```
GET    /friends                    # Get friends list
POST   /friends/request/:userId    # Send friend request
POST   /friends/accept/:userId     # Accept request
POST   /friends/decline/:userId    # Decline request
DELETE /friends/:userId            # Remove friend
POST   /friends/block/:userId      # Block user
```

### Challenges
```
GET    /challenges                 # Get my challenges
POST   /challenges                 # Send challenge
GET    /challenges/:id             # Get challenge details
POST   /challenges/:id/accept      # Accept challenge
POST   /challenges/:id/decline     # Decline challenge
DELETE /challenges/:id             # Cancel challenge
```

### Matches
```
GET    /matches                    # Get my matches
POST   /matches                    # Create match (from challenge)
GET    /matches/:id                # Get match details
PATCH  /matches/:id/start          # Start match
PATCH  /matches/:id/sets/:number   # Update set score
POST   /matches/:id/confirm        # Confirm match result
POST   /matches/:id/dispute        # Dispute match
DELETE /matches/:id                # Cancel match
GET    /matches/:id/head-to-head   # Get H2H stats
```

### Venues
```
GET    /venues                     # List venues
GET    /venues/nearby              # Nearby venues
GET    /venues/:id                 # Venue details
GET    /venues/:id/reviews         # Venue reviews
POST   /venues/:id/reviews         # Add review
GET    /venues/:id/members         # Venue members
POST   /venues/:id/join            # Join venue
DELETE /venues/:id/leave           # Leave venue

# Venue Booking
GET    /venues/:id/availability    # Check availability
POST   /venues/:id/bookings        # Create booking
GET    /venues/:id/bookings        # My bookings at venue

# Venue Management (Owner)
POST   /venues                     # Create venue
PATCH  /venues/:id                 # Update venue
DELETE /venues/:id                 # Delete venue
GET    /venues/:id/dashboard       # Venue dashboard stats
```

### Home Tables
```
GET    /tables                     # List my tables
POST   /tables                     # Create table
GET    /tables/:id                 # Table details
PATCH  /tables/:id                 # Update table
DELETE /tables/:id                 # Delete table
POST   /tables/:id/invite          # Invite friend
GET    /tables/public              # Public tables nearby
```

### Tournaments
```
GET    /tournaments                # List tournaments
GET    /tournaments/:id            # Tournament details
GET    /tournaments/:id/bracket    # Get bracket
GET    /tournaments/:id/entries    # Get entries
POST   /tournaments/:id/register   # Register
DELETE /tournaments/:id/withdraw   # Withdraw
POST   /tournaments/:id/checkin    # Check-in

# Tournament Management (Organizer)
POST   /tournaments                # Create tournament
PATCH  /tournaments/:id            # Update tournament
DELETE /tournaments/:id            # Delete tournament
POST   /tournaments/:id/bracket/generate  # Generate bracket
PATCH  /tournaments/:id/bracket    # Update bracket
```

### Chat
```
GET    /conversations              # List conversations
GET    /conversations/:userId      # Get conversation with user
POST   /conversations/:userId      # Send message
PATCH  /messages/:id/read          # Mark as read
```

### Notifications
```
GET    /notifications              # List notifications
PATCH  /notifications/:id/read     # Mark as read
PATCH  /notifications/read-all     # Mark all as read
DELETE /notifications/:id          # Delete notification
```

### Marketplace
```
GET    /products                   # List products
GET    /products/:id               # Product details
GET    /products/:id/reviews       # Product reviews
POST   /products/:id/reviews       # Add review

# Cart
GET    /cart                       # Get cart
POST   /cart/items                 # Add to cart
PATCH  /cart/items/:id             # Update quantity
DELETE /cart/items/:id             # Remove from cart

# Orders
GET    /orders                     # My orders
POST   /orders                     # Create order
GET    /orders/:id                 # Order details
POST   /orders/:id/cancel          # Cancel order

# Seller
POST   /seller/products            # Add product
PATCH  /seller/products/:id        # Update product
DELETE /seller/products/:id        # Delete product
GET    /seller/dashboard           # Seller dashboard
```

### Payments
```
POST   /payments/create            # Create payment
POST   /payments/webhook           # Payment webhook
GET    /payments/:id/status        # Check status
```

### Premium
```
GET    /premium/plans              # Get plans
POST   /premium/subscribe          # Subscribe
DELETE /premium/cancel             # Cancel subscription
```

---

## 📱 Mobile App Structure (Flutter)

```
lib/
├── main.dart
├── app/
│   ├── app.dart                  # MaterialApp & Theme
│   └── router.dart               # GoRouter config
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── api_endpoints.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── text_styles.dart
│   ├── utils/
│   │   ├── extensions.dart
│   │   ├── helpers.dart
│   │   └── validators.dart
│   └── errors/
│       └── exceptions.dart
├── data/
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── match_model.dart
│   │   ├── venue_model.dart
│   │   └── ...
│   ├── repositories/
│   │   ├── auth_repository.dart
│   │   ├── user_repository.dart
│   │   ├── match_repository.dart
│   │   └── ...
│   └── datasources/
│       ├── remote/
│       │   ├── api_client.dart
│       │   └── socket_client.dart
│       └── local/
│           └── local_storage.dart
├── domain/
│   ├── entities/
│   │   ├── user.dart
│   │   ├── match.dart
│   │   └── ...
│   └── usecases/
│       ├── auth/
│       ├── matches/
│       └── ...
├── presentation/
│   ├── providers/                # Riverpod providers
│   │   ├── auth_provider.dart
│   │   ├── user_provider.dart
│   │   └── ...
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   ├── register_screen.dart
│   │   │   └── forgot_password_screen.dart
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   ├── search/
│   │   │   └── search_screen.dart
│   │   ├── play/
│   │   │   ├── play_screen.dart
│   │   │   └── match_setup_screen.dart
│   │   ├── chat/
│   │   │   ├── chat_list_screen.dart
│   │   │   └── chat_room_screen.dart
│   │   ├── profile/
│   │   │   ├── profile_screen.dart
│   │   │   └── edit_profile_screen.dart
│   │   ├── venue/
│   │   │   ├── venue_list_screen.dart
│   │   │   └── venue_detail_screen.dart
│   │   └── tournament/
│   │       └── ...
│   └── widgets/
│       ├── common/
│       │   ├── custom_button.dart
│       │   ├── custom_text_field.dart
│       │   └── loading_widget.dart
│       ├── cards/
│       │   ├── user_card.dart
│       │   ├── match_card.dart
│       │   └── venue_card.dart
│       └── dialogs/
│           └── ...
└── services/
    ├── push_notification_service.dart
    ├── location_service.dart
    └── analytics_service.dart
```

### Flutter Dependencies (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  flutter_riverpod: ^2.4.0
  
  # Navigation
  go_router: ^12.0.0
  
  # Network
  dio: ^5.4.0
  socket_io_client: ^2.0.0
  
  # Local Storage
  hive: ^2.2.0
  hive_flutter: ^1.1.0
  shared_preferences: ^2.2.0
  flutter_secure_storage: ^9.0.0
  
  # UI
  google_fonts: ^6.1.0
  flutter_svg: ^2.0.0
  cached_network_image: ^3.3.0
  shimmer: ^3.0.0
  flutter_animate: ^4.3.0
  
  # Forms
  flutter_form_builder: ^9.1.0
  form_builder_validators: ^9.1.0
  
  # Maps & Location
  google_maps_flutter: ^2.5.0
  geolocator: ^10.1.0
  geocoding: ^2.1.0
  
  # Charts
  fl_chart: ^0.65.0
  
  # Utils
  intl: ^0.18.0
  timeago: ^3.6.0
  url_launcher: ^6.2.0
  share_plus: ^7.2.0
  image_picker: ^1.0.0
  
  # Firebase
  firebase_core: ^2.24.0
  firebase_messaging: ^14.7.0
  firebase_analytics: ^10.7.0
  
  # Auth
  google_sign_in: ^6.1.0
  sign_in_with_apple: ^5.0.0
  
  # Payment
  midtrans_sdk: ^1.2.0
```

---

## ⚡ Real-time Features

### WebSocket Events

```typescript
// Connection
socket.on('connect')
socket.on('disconnect')

// Presence
socket.emit('user:online')
socket.emit('user:offline')
socket.on('friend:online', { userId })
socket.on('friend:offline', { userId })

// Challenges
socket.on('challenge:received', { challenge })
socket.on('challenge:accepted', { challengeId, matchId })
socket.on('challenge:declined', { challengeId })

// Live Match
socket.emit('match:join', { matchId })
socket.emit('match:leave', { matchId })
socket.on('match:score_update', { matchId, setNumber, scores })
socket.on('match:set_complete', { matchId, setNumber, winner })
socket.on('match:complete', { matchId, winnerId })

// Chat
socket.emit('chat:typing', { receiverId })
socket.on('chat:typing', { senderId })
socket.on('chat:message', { message })
socket.on('chat:read', { messageIds })

// Notifications
socket.on('notification:new', { notification })
```

---

## 🔒 Security

### Authentication
- JWT with refresh token rotation
- Token expiry: Access (15min), Refresh (7 days)
- Secure cookie storage for web
- Biometric auth support for mobile

### Authorization
- Role-based access control (RBAC)
- Resource-level permissions
- API rate limiting

### Data Protection
- Password hashing with bcrypt
- Data encryption at rest
- HTTPS only
- Input sanitization
- SQL injection prevention (Prisma)

---

## 📅 Development Timeline

| Phase | Duration | Deliverables |
|-------|----------|--------------|
| **Phase 1: Foundation** | 4 weeks | Auth, User, Profile, Database |
| **Phase 2: Core Match** | 4 weeks | Challenge, Match, Rating, History |
| **Phase 3: Venues** | 3 weeks | Venue List, Details, Booking |
| **Phase 4: Social** | 3 weeks | Friends, Chat, Notifications |
| **Phase 5: Tournaments** | 4 weeks | Create, Bracket, Live |
| **Phase 6: Marketplace** | 3 weeks | Products, Cart, Orders |
| **Phase 7: Premium** | 2 weeks | Subscription, Features |
| **Phase 8: Polish** | 3 weeks | Testing, Performance, Launch |

**Total: ~26 weeks (6.5 months)**

---

## 🚀 Deployment Checklist

- [ ] Environment variables configured
- [ ] Database migrations applied
- [ ] Redis cache running
- [ ] File storage configured
- [ ] Payment gateway integrated
- [ ] Push notifications setup
- [ ] Analytics tracking added
- [ ] Error monitoring enabled
- [ ] SSL certificates valid
- [ ] App Store / Play Store approved

---

> **Document Version**: 1.0  
> **Last Updated**: Desember 2024

-- PingpongHub Database Schema for Supabase
-- Run this in Supabase SQL Editor

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ========== PROFILES ==========
CREATE TABLE IF NOT EXISTS profiles (
  id UUID REFERENCES auth.users PRIMARY KEY,
  email TEXT,
  name TEXT NOT NULL,
  username TEXT UNIQUE,
  avatar_url TEXT,
  bio TEXT,
  
  -- Location
  city TEXT,
  province TEXT,
  latitude DECIMAL,
  longitude DECIMAL,
  
  -- Playing style
  grip_style TEXT DEFAULT 'SHAKEHAND' CHECK (grip_style IN ('SHAKEHAND', 'PENHOLD', 'SEEMILLER')),
  play_style TEXT DEFAULT 'ALLROUND' CHECK (play_style IN ('OFFENSIVE', 'DEFENSIVE', 'ALLROUND')),
  
  -- Stats
  rating_mr INTEGER DEFAULT 1000,
  level INTEGER DEFAULT 1,
  xp INTEGER DEFAULT 0,
  total_matches INTEGER DEFAULT 0,
  wins INTEGER DEFAULT 0,
  losses INTEGER DEFAULT 0,
  current_streak INTEGER DEFAULT 0,
  best_streak INTEGER DEFAULT 0,
  
  -- Status
  is_premium BOOLEAN DEFAULT FALSE,
  is_online BOOLEAN DEFAULT FALSE,
  last_active_at TIMESTAMPTZ,
  
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ========== VENUES ==========
CREATE TABLE IF NOT EXISTS venues (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  owner_id UUID REFERENCES profiles(id),
  
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  description TEXT,
  address TEXT NOT NULL,
  city TEXT NOT NULL,
  province TEXT,
  latitude DECIMAL NOT NULL,
  longitude DECIMAL NOT NULL,
  phone TEXT,
  
  table_count INTEGER DEFAULT 1,
  price_per_hour DECIMAL,
  
  facilities JSONB DEFAULT '[]',
  opening_hours JSONB,
  images TEXT[] DEFAULT '{}',
  
  is_verified BOOLEAN DEFAULT FALSE,
  is_active BOOLEAN DEFAULT TRUE,
  
  rating DECIMAL DEFAULT 0,
  review_count INTEGER DEFAULT 0,
  
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ========== MATCHES ==========
CREATE TABLE IF NOT EXISTS matches (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  player1_id UUID REFERENCES profiles(id) NOT NULL,
  player2_id UUID REFERENCES profiles(id) NOT NULL,
  winner_id UUID REFERENCES profiles(id),
  
  type TEXT DEFAULT 'RANKED' CHECK (type IN ('RANKED', 'FRIENDLY', 'TOURNAMENT')),
  status TEXT DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED', 'DISPUTED')),
  best_of INTEGER DEFAULT 5,
  
  player1_rating_before INTEGER,
  player2_rating_before INTEGER,
  player1_rating_change INTEGER,
  player2_rating_change INTEGER,
  
  venue_id UUID REFERENCES venues(id),
  tournament_id UUID,
  
  started_at TIMESTAMPTZ,
  completed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ========== MATCH SETS ==========
CREATE TABLE IF NOT EXISTS match_sets (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  match_id UUID REFERENCES matches(id) ON DELETE CASCADE NOT NULL,
  set_number INTEGER NOT NULL,
  player1_score INTEGER DEFAULT 0,
  player2_score INTEGER DEFAULT 0,
  
  UNIQUE(match_id, set_number)
);

-- ========== CHALLENGES ==========
CREATE TABLE IF NOT EXISTS challenges (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  challenger_id UUID REFERENCES profiles(id) NOT NULL,
  challenged_id UUID REFERENCES profiles(id) NOT NULL,
  
  match_type TEXT DEFAULT 'RANKED' CHECK (match_type IN ('RANKED', 'FRIENDLY')),
  best_of INTEGER DEFAULT 5,
  message TEXT,
  
  status TEXT DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'ACCEPTED', 'DECLINED', 'EXPIRED', 'CANCELLED')),
  expires_at TIMESTAMPTZ NOT NULL,
  responded_at TIMESTAMPTZ,
  
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ========== VENUE REVIEWS ==========
CREATE TABLE IF NOT EXISTS venue_reviews (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  venue_id UUID REFERENCES venues(id) ON DELETE CASCADE NOT NULL,
  user_id UUID REFERENCES profiles(id) NOT NULL,
  
  rating INTEGER CHECK (rating >= 1 AND rating <= 5),
  comment TEXT,
  images TEXT[] DEFAULT '{}',
  
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ========== MESSAGES ==========
CREATE TABLE IF NOT EXISTS messages (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  sender_id UUID REFERENCES profiles(id) NOT NULL,
  receiver_id UUID REFERENCES profiles(id) NOT NULL,
  
  content TEXT NOT NULL,
  is_read BOOLEAN DEFAULT FALSE,
  read_at TIMESTAMPTZ,
  
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ========== FRIENDSHIPS ==========
CREATE TABLE IF NOT EXISTS friendships (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  user_id UUID REFERENCES profiles(id) NOT NULL,
  friend_id UUID REFERENCES profiles(id) NOT NULL,
  
  status TEXT DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'ACCEPTED', 'BLOCKED')),
  
  created_at TIMESTAMPTZ DEFAULT NOW(),
  accepted_at TIMESTAMPTZ,
  
  UNIQUE(user_id, friend_id)
);

-- ========== BADGES ==========
CREATE TABLE IF NOT EXISTS badges (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  code TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL,
  description TEXT,
  icon_url TEXT,
  category TEXT CHECK (category IN ('COMPETITION', 'PERFORMANCE', 'SOCIAL', 'SPECIAL')),
  requirement JSONB,
  xp_reward INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS user_badges (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  user_id UUID REFERENCES profiles(id) NOT NULL,
  badge_id UUID REFERENCES badges(id) NOT NULL,
  earned_at TIMESTAMPTZ DEFAULT NOW(),
  
  UNIQUE(user_id, badge_id)
);

-- ========== NOTIFICATIONS ==========
CREATE TABLE IF NOT EXISTS notifications (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  user_id UUID REFERENCES profiles(id) NOT NULL,
  
  type TEXT NOT NULL,
  title TEXT NOT NULL,
  body TEXT,
  data JSONB,
  
  is_read BOOLEAN DEFAULT FALSE,
  read_at TIMESTAMPTZ,
  
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ========== TOURNAMENTS ==========
CREATE TABLE IF NOT EXISTS tournaments (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  organizer_id UUID REFERENCES profiles(id) NOT NULL,
  venue_id UUID REFERENCES venues(id),
  
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  description TEXT,
  rules TEXT,
  banner_url TEXT,
  
  format TEXT DEFAULT 'SINGLE_ELIMINATION' CHECK (format IN ('SINGLE_ELIMINATION', 'DOUBLE_ELIMINATION', 'ROUND_ROBIN', 'GROUP_STAGE')),
  category TEXT DEFAULT 'OPEN' CHECK (category IN ('OPEN', 'MALE', 'FEMALE', 'DOUBLES', 'U17', 'U21', 'VETERAN_40', 'VETERAN_50')),
  max_participants INTEGER NOT NULL,
  current_participants INTEGER DEFAULT 0,
  
  registration_fee DECIMAL,
  prize_pool DECIMAL,
  
  registration_start TIMESTAMPTZ NOT NULL,
  registration_end TIMESTAMPTZ NOT NULL,
  start_date TIMESTAMPTZ NOT NULL,
  end_date TIMESTAMPTZ,
  
  status TEXT DEFAULT 'DRAFT' CHECK (status IN ('DRAFT', 'REGISTRATION_OPEN', 'REGISTRATION_CLOSED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED')),
  is_ranked BOOLEAN DEFAULT TRUE,
  has_third_place BOOLEAN DEFAULT FALSE,
  
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ========== TOURNAMENT ENTRIES ==========
CREATE TABLE IF NOT EXISTS tournament_entries (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  tournament_id UUID REFERENCES tournaments(id) ON DELETE CASCADE NOT NULL,
  user_id UUID REFERENCES profiles(id) NOT NULL,
  
  seed_number INTEGER,
  status TEXT DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'CONFIRMED', 'CHECKED_IN', 'ELIMINATED', 'WINNER')),
  paid_at TIMESTAMPTZ,
  
  created_at TIMESTAMPTZ DEFAULT NOW(),
  
  UNIQUE(tournament_id, user_id)
);

-- ========== ROW LEVEL SECURITY ==========

-- Enable RLS on all tables
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE matches ENABLE ROW LEVEL SECURITY;
ALTER TABLE match_sets ENABLE ROW LEVEL SECURITY;
ALTER TABLE challenges ENABLE ROW LEVEL SECURITY;
ALTER TABLE venues ENABLE ROW LEVEL SECURITY;
ALTER TABLE venue_reviews ENABLE ROW LEVEL SECURITY;
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE friendships ENABLE ROW LEVEL SECURITY;
ALTER TABLE badges ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_badges ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE tournaments ENABLE ROW LEVEL SECURITY;
ALTER TABLE tournament_entries ENABLE ROW LEVEL SECURITY;

-- Profiles policies
CREATE POLICY "Public profiles are viewable by everyone" ON profiles
  FOR SELECT USING (true);

CREATE POLICY "Users can update own profile" ON profiles
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own profile" ON profiles
  FOR INSERT WITH CHECK (auth.uid() = id);

-- Matches policies
CREATE POLICY "Matches are viewable by everyone" ON matches
  FOR SELECT USING (true);

CREATE POLICY "Authenticated users can create matches" ON matches
  FOR INSERT WITH CHECK (auth.uid() IN (player1_id, player2_id));

CREATE POLICY "Players can update their matches" ON matches
  FOR UPDATE USING (auth.uid() IN (player1_id, player2_id));

-- Match sets policies
CREATE POLICY "Match sets are viewable by everyone" ON match_sets
  FOR SELECT USING (true);

CREATE POLICY "Match participants can manage sets" ON match_sets
  FOR ALL USING (
    EXISTS (
      SELECT 1 FROM matches 
      WHERE matches.id = match_sets.match_id 
      AND auth.uid() IN (matches.player1_id, matches.player2_id)
    )
  );

-- Challenges policies
CREATE POLICY "Users can view their challenges" ON challenges
  FOR SELECT USING (auth.uid() IN (challenger_id, challenged_id));

CREATE POLICY "Authenticated users can create challenges" ON challenges
  FOR INSERT WITH CHECK (auth.uid() = challenger_id);

CREATE POLICY "Challenge participants can update" ON challenges
  FOR UPDATE USING (auth.uid() IN (challenger_id, challenged_id));

-- Venues policies
CREATE POLICY "Venues are viewable by everyone" ON venues
  FOR SELECT USING (true);

CREATE POLICY "Venue owners can update" ON venues
  FOR UPDATE USING (auth.uid() = owner_id);

-- Messages policies
CREATE POLICY "Users can view their messages" ON messages
  FOR SELECT USING (auth.uid() IN (sender_id, receiver_id));

CREATE POLICY "Authenticated users can send messages" ON messages
  FOR INSERT WITH CHECK (auth.uid() = sender_id);

CREATE POLICY "Users can update their messages" ON messages
  FOR UPDATE USING (auth.uid() IN (sender_id, receiver_id));

-- Notifications policies
CREATE POLICY "Users can view own notifications" ON notifications
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can update own notifications" ON notifications
  FOR UPDATE USING (auth.uid() = user_id);

-- Badges policies
CREATE POLICY "Badges are viewable by everyone" ON badges
  FOR SELECT USING (true);

-- User badges policies
CREATE POLICY "User badges are viewable by everyone" ON user_badges
  FOR SELECT USING (true);

-- ========== FUNCTIONS ==========

-- Function to create profile on signup
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, email, name, username)
  VALUES (
    NEW.id,
    NEW.email,
    COALESCE(NEW.raw_user_meta_data->>'name', split_part(NEW.email, '@', 1)),
    split_part(NEW.email, '@', 1)
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger for new user
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- Function to update player stats after match
CREATE OR REPLACE FUNCTION update_player_stats_after_match(
  p_match_id UUID,
  p_winner_id UUID,
  p_player1_change INTEGER,
  p_player2_change INTEGER
)
RETURNS VOID AS $$
DECLARE
  v_player1_id UUID;
  v_player2_id UUID;
BEGIN
  SELECT player1_id, player2_id INTO v_player1_id, v_player2_id
  FROM matches WHERE id = p_match_id;
  
  -- Update player 1
  UPDATE profiles SET
    rating_mr = rating_mr + p_player1_change,
    total_matches = total_matches + 1,
    wins = CASE WHEN v_player1_id = p_winner_id THEN wins + 1 ELSE wins END,
    losses = CASE WHEN v_player1_id != p_winner_id THEN losses + 1 ELSE losses END,
    current_streak = CASE 
      WHEN v_player1_id = p_winner_id THEN current_streak + 1 
      ELSE 0 
    END,
    best_streak = CASE 
      WHEN v_player1_id = p_winner_id AND current_streak + 1 > best_streak 
      THEN current_streak + 1 
      ELSE best_streak 
    END,
    xp = xp + CASE WHEN v_player1_id = p_winner_id THEN 100 ELSE 25 END,
    updated_at = NOW()
  WHERE id = v_player1_id;
  
  -- Update player 2
  UPDATE profiles SET
    rating_mr = rating_mr + p_player2_change,
    total_matches = total_matches + 1,
    wins = CASE WHEN v_player2_id = p_winner_id THEN wins + 1 ELSE wins END,
    losses = CASE WHEN v_player2_id != p_winner_id THEN losses + 1 ELSE losses END,
    current_streak = CASE 
      WHEN v_player2_id = p_winner_id THEN current_streak + 1 
      ELSE 0 
    END,
    best_streak = CASE 
      WHEN v_player2_id = p_winner_id AND current_streak + 1 > best_streak 
      THEN current_streak + 1 
      ELSE best_streak 
    END,
    xp = xp + CASE WHEN v_player2_id = p_winner_id THEN 100 ELSE 25 END,
    updated_at = NOW()
  WHERE id = v_player2_id;
  
  -- Update levels based on XP
  UPDATE profiles SET
    level = (xp / 1000) + 1
  WHERE id IN (v_player1_id, v_player2_id);
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ========== SEED DATA ==========

-- ========== BOOKINGS ==========
CREATE TABLE IF NOT EXISTS bookings (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  venue_id UUID REFERENCES venues(id) NOT NULL,
  user_id UUID REFERENCES profiles(id) NOT NULL,
  
  table_number INTEGER,
  date DATE NOT NULL,
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  duration_hours DECIMAL,
  
  total_price DECIMAL,
  status TEXT DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'CONFIRMED', 'CANCELLED', 'COMPLETED')),
  
  notes TEXT,
  confirmed_at TIMESTAMPTZ,
  cancelled_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create index for booking queries
CREATE INDEX IF NOT EXISTS idx_bookings_venue ON bookings(venue_id);
CREATE INDEX IF NOT EXISTS idx_bookings_user ON bookings(user_id);
CREATE INDEX IF NOT EXISTS idx_bookings_date ON bookings(date);

-- Insert some default badges
INSERT INTO badges (code, name, description, category, requirement, xp_reward) VALUES
  ('first_win', 'Kemenangan Pertama', 'Menangkan pertandingan pertamamu', 'COMPETITION', '{"wins": 1}', 50),
  ('streak_5', 'Hot Streak', 'Menang 5 pertandingan berturut-turut', 'PERFORMANCE', '{"streak": 5}', 100),
  ('matches_10', 'Reguler', 'Mainkan 10 pertandingan', 'COMPETITION', '{"matches": 10}', 75),
  ('matches_50', 'Veteran', 'Mainkan 50 pertandingan', 'COMPETITION', '{"matches": 50}', 200),
  ('rating_1500', 'Rising Star', 'Capai rating 1500', 'PERFORMANCE', '{"rating": 1500}', 150),
  ('rating_2000', 'Master', 'Capai rating 2000', 'PERFORMANCE', '{"rating": 2000}', 300),
  ('tournament_winner', 'Juara Turnamen', 'Menangkan turnamen pertamamu', 'SPECIAL', '{"tournament_win": 1}', 500)
ON CONFLICT (code) DO NOTHING;

-- Insert sample venues
INSERT INTO venues (name, slug, address, city, latitude, longitude, table_count, price_per_hour, facilities, is_verified) VALUES
  ('GOR Bulungan', 'gor-bulungan', 'Jl. Bulungan No.1, Kebayoran Baru', 'Jakarta Selatan', -6.2441, 106.7973, 8, 50000, '["AC", "PARKING", "CANTEEN", "WIFI"]', true),
  ('PTM Sejahtera', 'ptm-sejahtera', 'Jl. Kemang Raya No.45', 'Jakarta Selatan', -6.2608, 106.8131, 4, 40000, '["AC", "PARKING", "TOILET"]', true),
  ('GBK Arena', 'gbk-arena', 'Gelora Bung Karno, Senayan', 'Jakarta Pusat', -6.2186, 106.8020, 12, 75000, '["AC", "PARKING", "CANTEEN", "WIFI", "TOILET", "LOCKER"]', true)
ON CONFLICT (slug) DO NOTHING;

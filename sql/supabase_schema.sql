-- Supabase schema for Parenting Digital app
-- Run this whole file in Supabase SQL Editor (Project > SQL Editor > New query)

-- 1) Required extension for gen_random_uuid
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 2) Profiles table (user profiles linked to auth.users)
CREATE TABLE IF NOT EXISTS public.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone_number TEXT,
  profile_image_url TEXT DEFAULT '',
  children_ids UUID[] DEFAULT '{}',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3) Children table (each child belongs to a user)
CREATE TABLE IF NOT EXISTS public.children (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  nickname TEXT,
  birth_date DATE NOT NULL,
  gender TEXT,
  profile_image_url TEXT DEFAULT '',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4) Development notes (per user, per child)
CREATE TABLE IF NOT EXISTS public.development_notes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  child_id UUID REFERENCES public.children(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  milestone_type TEXT,
  achieved_date DATE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5) Professionals (doctors / experts listed in app)
CREATE TABLE IF NOT EXISTS public.professionals (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  title TEXT,
  specialty TEXT,
  bio TEXT,
  contact_info JSONB,
  profile_image_url TEXT DEFAULT '',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6) Consultations (user initiated consultations / logs)
CREATE TABLE IF NOT EXISTS public.consultations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  professional_id UUID REFERENCES public.professionals(id),
  topic TEXT,
  notes TEXT,
  consultation_date TIMESTAMPTZ,
  status TEXT DEFAULT 'pending',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7) Articles (optional dynamic store for articles)
CREATE TABLE IF NOT EXISTS public.articles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  slug TEXT UNIQUE,
  description TEXT,
  content TEXT,
  author TEXT,
  category TEXT,
  age_categories TEXT[] DEFAULT '{}',
  image_url TEXT,
  reading_time INT,
  published_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 8) Videos (optional dynamic store for videos)
CREATE TABLE IF NOT EXISTS public.videos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  description TEXT,
  video_url TEXT,
  thumbnail_url TEXT,
  instructor TEXT,
  age_categories TEXT[] DEFAULT '{}',
  category TEXT,
  uploaded_date TIMESTAMPTZ,
  duration INT,
  rating NUMERIC(2,1),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 9) Notifications (per user)
CREATE TABLE IF NOT EXISTS public.notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  title TEXT,
  body TEXT,
  data JSONB DEFAULT '{}',
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 10) User settings (key/value per user)
CREATE TABLE IF NOT EXISTS public.user_settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  key TEXT NOT NULL,
  value JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 11) Indexes to improve performance
CREATE INDEX IF NOT EXISTS idx_children_user_id ON public.children (user_id);
CREATE INDEX IF NOT EXISTS idx_devnotes_user_id ON public.development_notes (user_id);
CREATE INDEX IF NOT EXISTS idx_devnotes_child_id ON public.development_notes (child_id);
CREATE INDEX IF NOT EXISTS idx_consultations_user_id ON public.consultations (user_id);
CREATE INDEX IF NOT EXISTS idx_notifications_user_id ON public.notifications (user_id);

-- 12) Triggers: updated_at helper
CREATE OR REPLACE FUNCTION public.update_timestamp()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_children_updated_at
BEFORE UPDATE ON public.children
FOR EACH ROW
EXECUTE PROCEDURE public.update_timestamp();

CREATE TRIGGER trg_update_profiles_updated_at
BEFORE UPDATE ON public.profiles
FOR EACH ROW
EXECUTE PROCEDURE public.update_timestamp();

CREATE TRIGGER trg_update_development_notes_updated_at
BEFORE UPDATE ON public.development_notes
FOR EACH ROW
EXECUTE PROCEDURE public.update_timestamp();

CREATE TRIGGER trg_update_consultations_updated_at
BEFORE UPDATE ON public.consultations
FOR EACH ROW
EXECUTE PROCEDURE public.update_timestamp();

CREATE TRIGGER trg_update_user_settings_updated_at
BEFORE UPDATE ON public.user_settings
FOR EACH ROW
EXECUTE PROCEDURE public.update_timestamp();

-- 13) Enable Row Level Security and policies for user-owned tables
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.children ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.development_notes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.consultations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_settings ENABLE ROW LEVEL SECURITY;

-- Policy: profiles (user can select/update/insert own profile)
CREATE POLICY "Profiles: select own" ON public.profiles
  FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Profiles: insert own" ON public.profiles
  FOR INSERT WITH CHECK (auth.uid() = id);
CREATE POLICY "Profiles: update own" ON public.profiles
  FOR UPDATE USING (auth.uid() = id) WITH CHECK (auth.uid() = id);

-- Policy: children (users can manage own children)
CREATE POLICY "Children: manage own" ON public.children
  FOR ALL USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- Policy: development_notes (users can manage own notes)
CREATE POLICY "DevNotes: manage own" ON public.development_notes
  FOR ALL USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- Policy: consultations
CREATE POLICY "Consultations: manage own" ON public.consultations
  FOR ALL USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- Policy: notifications
CREATE POLICY "Notifications: own" ON public.notifications
  FOR ALL USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- Policy: user_settings
CREATE POLICY "UserSettings: own" ON public.user_settings
  FOR ALL USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- 14) Public read for Articles, Videos, Professionals (so frontend can fetch without auth)
ALTER TABLE public.articles ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Articles: public read" ON public.articles
  FOR SELECT USING (true);

ALTER TABLE public.videos ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Videos: public read" ON public.videos
  FOR SELECT USING (true);

ALTER TABLE public.professionals ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Professionals: public read" ON public.professionals
  FOR SELECT USING (true);

-- 15) Optional: populate sample professional(s)
-- Only insert if the table exists to avoid errors when running partial scripts
DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM information_schema.tables
    WHERE table_schema = 'public' AND table_name = 'professionals'
  ) THEN
    INSERT INTO public.professionals (name, title, specialty, bio, contact_info)
    VALUES (
      'dr. Siti Nurhaliza',
      'Sp.A',
      'Pediatrics',
      'Dokter spesialis anak berpengalaman',
      jsonb_build_object('phone','081234567890')
    )
    ON CONFLICT DO NOTHING;
  END IF;
END
$$;

-- End of schema

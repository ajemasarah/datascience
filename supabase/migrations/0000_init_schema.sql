/*
          # [Initial Schema Setup]
          This script sets up the initial database schema for the educational platform.

          ## Query Description: This script creates the necessary tables for courses, blog posts, and user profiles. It defines user roles, sets up row-level security (RLS) policies to control data access, and creates database functions and triggers to automate profile creation on user signup and to manage timestamps. This is a foundational step and is safe to run on a new project.

          ## Metadata:
          - Schema-Category: "Structural"
          - Impact-Level: "High"
          - Requires-Backup: false
          - Reversible: false

          ## Structure Details:
          - Tables Created: `courses`, `blog_posts`, `profiles`
          - Types Created: `course_category`, `user_role`
          - Functions Created: `handle_new_user`, `get_user_role`, `update_updated_at_column`
          - Triggers Created: `on_auth_user_created`, `update_courses_updated_at`, `update_blog_posts_updated_at`

          ## Security Implications:
          - RLS Status: Enabled on all new tables.
          - Policy Changes: Yes, new policies are created to define access rules.
            - Public users can read courses and blog posts.
            - Authenticated users can manage their own profiles.
            - Admins have full access to all data.
          - Auth Requirements: Policies are linked to user authentication status and roles.

          ## Performance Impact:
          - Indexes: Primary keys are automatically indexed.
          - Triggers: Triggers are added for automated actions, with minimal performance impact on writes.
          - Estimated Impact: Low.
          */

--
-- Enums for categories and user roles
--
CREATE TYPE public.course_category AS ENUM (
    'Data Analysis',
    'Machine Learning',
    'Deep Learning',
    'RAGs and MCPs',
    'AI in Physical Devices'
);

CREATE TYPE public.user_role AS ENUM (
    'student',
    'admin'
);

--
-- Courses Table
--
CREATE TABLE public.courses (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    description TEXT,
    syllabus JSONB,
    price NUMERIC(10, 2) NOT NULL,
    category public.course_category NOT NULL,
    created_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now()) NOT NULL
);
COMMENT ON TABLE public.courses IS 'Stores course information.';

--
-- Blog Posts Table
--
CREATE TABLE public.blog_posts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    content TEXT,
    author_id UUID REFERENCES auth.users(id),
    published_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now()) NOT NULL
);
COMMENT ON TABLE public.blog_posts IS 'Stores blog posts and articles.';

--
-- User Profiles Table
--
CREATE TABLE public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    full_name TEXT,
    avatar_url TEXT,
    role public.user_role DEFAULT 'student'::public.user_role NOT NULL,
    created_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMPTZ DEFAULT timezone('utc'::text, now()) NOT NULL
);
COMMENT ON TABLE public.profiles IS 'Stores public profile information for each user.';

--
-- Function to get user role
--
CREATE OR REPLACE FUNCTION public.get_user_role()
RETURNS public.user_role AS $$
DECLARE
    user_role public.user_role;
BEGIN
    SELECT role INTO user_role FROM public.profiles WHERE id = auth.uid();
    RETURN user_role;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;


--
-- Enable Row Level Security (RLS)
--
ALTER TABLE public.courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.blog_posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

--
-- RLS Policies for Courses
--
CREATE POLICY "Public can view all courses"
ON public.courses FOR SELECT
TO anon, authenticated
USING (true);

CREATE POLICY "Admins can manage courses"
ON public.courses FOR ALL
TO authenticated
USING (public.get_user_role() = 'admin')
WITH CHECK (public.get_user_role() = 'admin');

--
-- RLS Policies for Blog Posts
--
CREATE POLICY "Public can view published blog posts"
ON public.blog_posts FOR SELECT
TO anon, authenticated
USING (published_at IS NOT NULL AND published_at <= now());

CREATE POLICY "Admins can manage blog posts"
ON public.blog_posts FOR ALL
TO authenticated
USING (public.get_user_role() = 'admin')
WITH CHECK (public.get_user_role() = 'admin');

--
-- RLS Policies for Profiles
--
CREATE POLICY "Users can view their own profile"
ON public.profiles FOR SELECT
TO authenticated
USING (id = auth.uid());

CREATE POLICY "Users can update their own profile"
ON public.profiles FOR UPDATE
TO authenticated
USING (id = auth.uid())
WITH CHECK (id = auth.uid());

CREATE POLICY "Admins can view all profiles"
ON public.profiles FOR SELECT
TO authenticated
USING (public.get_user_role() = 'admin');

--
-- Function to create a profile for a new user
--
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.profiles (id, full_name, avatar_url)
    VALUES (new.id, new.raw_user_meta_data->>'full_name', new.raw_user_meta_data->>'avatar_url');
    RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

--
-- Trigger to call handle_new_user on new user signup
--
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

--
-- Function to update the 'updated_at' column
--
CREATE OR REPLACE FUNCTION public.update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
   NEW.updated_at = timezone('utc'::text, now());
   RETURN NEW;
END;
$$ language 'plpgsql';

--
-- Triggers to update 'updated_at' on table changes
--
CREATE TRIGGER update_courses_updated_at
BEFORE UPDATE ON public.courses
FOR EACH ROW EXECUTE PROCEDURE public.update_updated_at_column();

CREATE TRIGGER update_blog_posts_updated_at
BEFORE UPDATE ON public.blog_posts
FOR EACH ROW EXECUTE PROCEDURE public.update_updated_at_column();

CREATE TRIGGER update_profiles_updated_at
BEFORE UPDATE ON public.profiles
FOR EACH ROW EXECUTE PROCEDURE public.update_updated_at_column();

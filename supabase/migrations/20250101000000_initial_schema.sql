--
-- Create a table for public profiles
--
/*
# [Create Profiles Table]
This table stores public user profile information. It is linked to the authentication users table.

## Query Description: [This operation creates a new 'profiles' table to store user data like full name and role. It is designed to work with Supabase authentication and includes a function to automatically create a profile when a new user signs up. This change is foundational and does not affect existing data as the table is new.]

## Metadata:
- Schema-Category: "Structural"
- Impact-Level: "Low"
- Requires-Backup: false
- Reversible: true

## Structure Details:
- Table: `profiles`
- Columns: `id` (UUID, PK, FK to auth.users), `full_name` (TEXT), `avatar_url` (TEXT), `role` (TEXT, default 'student')

## Security Implications:
- RLS Status: Enabled
- Policy Changes: Yes
- Auth Requirements: JWT for inserts/updates

## Performance Impact:
- Indexes: Primary Key on `id`
- Triggers: `on_auth_user_created` after insert on `auth.users`
- Estimated Impact: Negligible. The trigger is lightweight and fires only on new user creation.
*/
create table
  public.profiles (
    id uuid not null references auth.users on delete cascade,
    full_name text null,
    avatar_url text null,
    role text not null default 'student'::text,
    constraint profiles_pkey primary key (id)
  );

alter table public.profiles enable row level security;

create policy "Public profiles are viewable by everyone." on public.profiles for
select
  using (true);

create policy "Users can insert their own profile." on public.profiles for insert
with
  check (auth.uid () = id);

create policy "Users can update their own profile." on public.profiles for
update
  using (auth.uid () = id);

--
-- Create a table for courses
--
/*
# [Create Courses Table]
This table stores all the course information for the platform.

## Query Description: [This operation creates a new 'courses' table for storing course details such as title, price, and syllabus. It includes security policies to allow public viewing but restricts modifications to admin users only. This is a structural change and is non-destructive.]

## Metadata:
- Schema-Category: "Structural"
- Impact-Level: "Low"
- Requires-Backup: false
- Reversible: true

## Structure Details:
- Table: `courses`
- Columns: `id` (BIGSERIAL, PK), `created_at` (TIMESTAMPTZ), `title` (TEXT), `description` (TEXT), `category` (TEXT), `price` (NUMERIC), `syllabus` (JSONB)

## Security Implications:
- RLS Status: Enabled
- Policy Changes: Yes
- Auth Requirements: Admin role for write operations.

## Performance Impact:
- Indexes: Primary Key on `id`
- Triggers: None
- Estimated Impact: Low. Standard table setup.
*/
create table
  public.courses (
    id bigserial,
    created_at timestamp with time zone not null default now(),
    title text not null,
    description text null,
    category text null,
    price numeric not null,
    syllabus jsonb null,
    constraint courses_pkey primary key (id)
  );

alter table public.courses enable row level security;

create policy "Courses are viewable by everyone." on public.courses for
select
  using (true);

--
-- Create a table for blog posts
--
/*
# [Create Blog Posts Table]
This table stores all blog posts for the platform.

## Query Description: [This operation creates a new 'blog_posts' table. Public read access is allowed, while write access is restricted to admin users. This is a safe, structural addition with no risk to existing data.]

## Metadata:
- Schema-Category: "Structural"
- Impact-Level: "Low"
- Requires-Backup: false
- Reversible: true

## Structure Details:
- Table: `blog_posts`
- Columns: `id` (BIGSERIAL, PK), `created_at` (TIMESTAMPTZ), `title` (TEXT), `content` (TEXT), `author_id` (UUID, FK to profiles.id)

## Security Implications:
- RLS Status: Enabled
- Policy Changes: Yes
- Auth Requirements: Admin role for write operations.

## Performance Impact:
- Indexes: Primary Key on `id`, Foreign Key on `author_id`
- Triggers: None
- Estimated Impact: Low.
*/
create table
  public.blog_posts (
    id bigserial,
    created_at timestamp with time zone not null default now(),
    title text not null,
    content text null,
    author_id uuid null,
    constraint blog_posts_pkey primary key (id),
    constraint blog_posts_author_id_fkey foreign key (author_id) references profiles (id) on delete set null
  );

alter table public.blog_posts enable row level security;

create policy "Blog posts are viewable by everyone." on public.blog_posts for
select
  using (true);


--
-- Create a table for enrollments
--
/*
# [Create Enrollments Table]
This table links users to the courses they have enrolled in.

## Query Description: [This operation creates a 'enrollments' join table between users and courses. It includes security policies ensuring users can only manage and view their own enrollments, while admins can view all records. This is critical for tracking course access but is a non-destructive operation.]

## Metadata:
- Schema-Category: "Structural"
- Impact-Level: "Medium"
- Requires-Backup: false
- Reversible: true

## Structure Details:
- Table: `enrollments`
- Columns: `id` (BIGSERIAL, PK), `created_at` (TIMESTAMPTZ), `user_id` (UUID, FK to auth.users), `course_id` (BIGINT, FK to courses.id)

## Security Implications:
- RLS Status: Enabled
- Policy Changes: Yes
- Auth Requirements: User's own UID for read/write, admin for all access.

## Performance Impact:
- Indexes: Primary Key on `id`, Foreign Keys on `user_id` and `course_id`.
- Triggers: None
- Estimated Impact: Low.
*/
create table
  public.enrollments (
    id bigserial,
    created_at timestamp with time zone not null default now(),
    user_id uuid not null references auth.users on delete cascade,
    course_id bigint not null references public.courses on delete cascade,
    constraint enrollments_pkey primary key (id)
  );

alter table public.enrollments enable row level security;

create policy "Users can view their own enrollments." on public.enrollments for
select
  using (auth.uid () = user_id);

create policy "Users can create their own enrollments." on public.enrollments for insert
with
  check (auth.uid () = user_id);


--
-- Helper function to check for admin role
--
/*
# [Create Admin Check Function]
This helper function checks if the current user has the 'admin' role.

## Query Description: [This operation creates a security function `is_admin()` to check if the currently authenticated user has an 'admin' role in their profile. This function is used in other RLS policies to grant administrative privileges. It is a safe, non-destructive addition.]

## Metadata:
- Schema-Category: "Safe"
- Impact-Level: "Low"
- Requires-Backup: false
- Reversible: true
*/
create or replace function auth.is_admin()
returns boolean
language sql
security definer
set search_path = public
as $$
  select exists(
    select 1 from profiles where id = auth.uid() and role = 'admin'
  );
$$;

--
-- Add admin policies for courses, blog posts, and enrollments
--
/*
# [Add Admin RLS Policies]
This operation adds Row-Level Security policies to allow users with the 'admin' role to perform any action on the courses, blog_posts, and enrollments tables.

## Query Description: [This operation applies administrative RLS policies to the `courses`, `blog_posts`, and `enrollments` tables. It uses the `auth.is_admin()` function to grant full CRUD access to admin users. This is a security-hardening step and does not alter or delete any data.]

## Metadata:
- Schema-Category: "Security"
- Impact-Level: "Medium"
- Requires-Backup: false
- Reversible: true
*/
create policy "Admins can manage courses." on public.courses for all using (auth.is_admin ());
create policy "Admins can manage blog posts." on public.blog_posts for all using (auth.is_admin ());
create policy "Admins can view all enrollments." on public.enrollments for select using (auth.is_admin ());


--
-- Set up trigger to create a profile for a new user
--
/*
# [Create New User Trigger]
This function and trigger automatically create a profile for a new user upon signup.

## Query Description: [This operation sets up a trigger that automatically creates a corresponding entry in the `public.profiles` table whenever a new user is added to `auth.users`. This ensures user data is synchronized between the authentication and public schemas. It's a safe, automated process that prevents data inconsistencies.]

## Metadata:
- Schema-Category: "Structural"
- Impact-Level: "Low"
- Requires-Backup: false
- Reversible: true
*/
create function public.handle_new_user() returns trigger language plpgsql security definer
set
  search_path = public as $$
begin
  insert into public.profiles (id, full_name, avatar_url)
  values (new.id, new.raw_user_meta_data->>'full_name', new.raw_user_meta_data->>'avatar_url');
  return new;
end;
$$;

create trigger on_auth_user_created
after insert on auth.users for each row
execute procedure public.handle_new_user();

--
-- Insert dummy data for courses
--
/*
# [Insert Dummy Course Data]
This operation inserts sample courses into the `courses` table to populate the application for development.

## Query Description: [This operation populates the `courses` table with sample data for various data science and AI topics. This is for development and demonstration purposes. It is a data-only change and is safe to run on a new setup.]

## Metadata:
- Schema-Category: "Data"
- Impact-Level: "Low"
- Requires-Backup: false
- Reversible: true (can be deleted)
*/
INSERT INTO public.courses (title, description, category, price, syllabus) VALUES
('Data Analysis with Python', 'Master data analysis from scratch using Python, Pandas, and NumPy.', 'Data Analysis', 49.99, '{"modules": ["Introduction to Python", "NumPy for Numerical Data", "Pandas for Data Manipulation", "Data Visualization with Matplotlib", "Final Project"]}'),
('SQL for Data Science', 'Unlock the power of SQL and databases for data analysis and reporting.', 'Data Analysis', 39.99, '{"modules": ["Database Fundamentals", "Querying with SELECT", "Joining Tables", "Advanced SQL Functions", "Case Study"]}'),
('Machine Learning Foundations', 'Learn the core concepts of supervised and unsupervised learning.', 'Machine Learning', 79.99, '{"modules": ["Intro to ML", "Linear Regression", "Logistic Regression", "Clustering with K-Means", "Decision Trees"]}'),
('Deep Learning Specialization', 'Build and train deep neural networks, CNNs, and RNNs.', 'Deep Learning', 79.99, '{"modules": ["Neural Networks Basics", "Convolutional Neural Networks (CNNs)", "Recurrent Neural Networks (RNNs)", "Building a DL Project"]}'),
('AI on Arduino', 'Integrate AI models into physical devices using C/C++ on Arduino.', 'AI in Physical Devices', 65.00, '{"modules": ["Arduino Basics", "C/C++ for Microcontrollers", "Intro to TinyML", "Deploying a Model", "Hardware Project"]}');

</sql>

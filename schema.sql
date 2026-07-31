-- ============================================================
-- ANSTRO database schema
-- Run this once inside your Supabase project's SQL Editor.
-- Supabase dashboard → SQL Editor → New query → paste all of
-- this → Run. It's safe to run only once.
-- ============================================================

-- Enable UUID generation
create extension if not exists "pgcrypto";

-- ---------- PROFILES ----------
-- One row per signed-up user. is_admin controls who can publish.
create table if not exists profiles (
  id uuid references auth.users on delete cascade primary key,
  email text,
  is_admin boolean default false,
  created_at timestamptz default now()
);

alter table profiles enable row level security;

create policy "Users can view their own profile"
  on profiles for select
  using (auth.uid() = id);

-- Automatically create a profile row whenever someone signs up.
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, email)
  values (new.id, new.email);
  return new;
end;
$$ language plpgsql security definer;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- ---------- ARTICLES ----------
create table if not exists articles (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  headline text not null,
  dek text,
  body text,
  byline text default 'Jai Pritam SK',
  tag text default 'Notebook',
  read_time text default '5 min',
  published boolean default false,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table articles enable row level security;

create policy "Anyone can read published articles"
  on articles for select
  using (published = true);

create policy "Admins can read all articles"
  on articles for select
  using (
    auth.uid() in (select id from profiles where is_admin = true)
  );

create policy "Admins can insert articles"
  on articles for insert
  with check (
    auth.uid() in (select id from profiles where is_admin = true)
  );

create policy "Admins can update articles"
  on articles for update
  using (
    auth.uid() in (select id from profiles where is_admin = true)
  );

create policy "Admins can delete articles"
  on articles for delete
  using (
    auth.uid() in (select id from profiles where is_admin = true)
  );

-- ---------- COMMENTS ----------
create table if not exists comments (
  id uuid primary key default gen_random_uuid(),
  article_id uuid references articles(id) on delete cascade not null,
  author_name text not null,
  body text not null,
  created_at timestamptz default now()
);

alter table comments enable row level security;

create policy "Anyone can read comments"
  on comments for select
  using (true);

create policy "Anyone can post a comment"
  on comments for insert
  with check (char_length(body) between 1 and 2000 and char_length(author_name) between 1 and 80);

-- ---------- Helpful index for search ----------
create index if not exists articles_search_idx
  on articles using gin (to_tsvector('english', headline || ' ' || coalesce(dek,'') || ' ' || coalesce(body,'')));

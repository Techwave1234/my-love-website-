-- Run this in your Supabase project: SQL Editor -> New query -> Run
-- Table for the birthday wish wall.

create table if not exists public.wishes (
  id          bigint generated always as identity primary key,
  name        text not null check (char_length(name) between 1 and 40),
  text        text not null check (char_length(text) between 1 and 280),
  date        text,
  created_at  timestamptz not null default now()
);

-- Allow anyone to read and insert wishes (public wall).
alter table public.wishes enable row level security;

create policy "wishes are readable by everyone"
  on public.wishes for select
  using (true);

create policy "anyone can post a wish"
  on public.wishes for insert
  with check (true);

-- Optional: index for newest-first ordering.
create index if not exists wishes_created_at_idx
  on public.wishes (created_at desc);

-- Grace: AI Life Coach & Therapist — Supabase Schema
-- Run this in your Supabase SQL editor before launching the app.

create table if not exists sessions (
  id          uuid primary key default gen_random_uuid(),
  created_at  timestamptz default now(),
  title       text,
  transcript  jsonb,
  pillar_ratings jsonb
);

create table if not exists commitments (
  id          uuid primary key default gen_random_uuid(),
  created_at  timestamptz default now(),
  text        text not null,
  status      text default 'active' check (status in ('active','done','carried')),
  session_id  uuid references sessions(id) on delete set null
);

create table if not exists checkins (
  id             uuid primary key default gen_random_uuid(),
  created_at     timestamptz default now(),
  pillar_ratings jsonb,
  notes          jsonb,
  streak_count   integer default 0
);

-- Enable Row Level Security (RLS) — adjust policies to your auth setup
alter table sessions    enable row level security;
alter table commitments enable row level security;
alter table checkins    enable row level security;

-- For personal use with anon key: allow all operations
-- (tighten these if you add Supabase Auth)
create policy "allow all sessions"    on sessions    for all using (true) with check (true);
create policy "allow all commitments" on commitments for all using (true) with check (true);
create policy "allow all checkins"    on checkins    for all using (true) with check (true);

-- System-Based CRS Supabase Database Setup
-- Copy everything in this file into Supabase > SQL Editor > New query > Run.

create table if not exists public.crs_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.crs_profiles enable row level security;

drop policy if exists "crs_select_own" on public.crs_profiles;
drop policy if exists "crs_insert_own" on public.crs_profiles;
drop policy if exists "crs_update_own" on public.crs_profiles;
drop policy if exists "crs_delete_own" on public.crs_profiles;

create policy "crs_select_own"
on public.crs_profiles
for select
to authenticated
using (auth.uid() = user_id);

create policy "crs_insert_own"
on public.crs_profiles
for insert
to authenticated
with check (auth.uid() = user_id);

create policy "crs_update_own"
on public.crs_profiles
for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "crs_delete_own"
on public.crs_profiles
for delete
to authenticated
using (auth.uid() = user_id);

-- Optional check after you create a login in the CRS app:
-- select * from public.crs_profiles;

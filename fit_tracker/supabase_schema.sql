-- Execute este SQL no SQL Editor do seu projeto Supabase.
create table if not exists public.fit_tracker_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.fit_tracker_data enable row level security;
drop policy if exists "Users can read own Fit Tracker data" on public.fit_tracker_data;
create policy "Users can read own Fit Tracker data" on public.fit_tracker_data
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can insert own Fit Tracker data" on public.fit_tracker_data;
create policy "Users can insert own Fit Tracker data" on public.fit_tracker_data
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update own Fit Tracker data" on public.fit_tracker_data;
create policy "Users can update own Fit Tracker data" on public.fit_tracker_data
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

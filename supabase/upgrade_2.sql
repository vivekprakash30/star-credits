-- Star Credits upgrade 2: savings goal, shared parent PIN, kindness bonuses.
-- Paste this whole file into Supabase: SQL Editor -> New query -> Run.
-- Safe to run more than once.

create table if not exists public.bonuses (
  id         bigint generated always as identity primary key,
  user_id    uuid    not null default auth.uid() references auth.users (id) on delete cascade,
  given_on   date    not null default current_date,
  amount     numeric(8,2) not null check (amount > 0),
  reason     text    not null default '',
  created_at timestamptz not null default now()
);

create table if not exists public.family_settings (
  user_id     uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  goal_name   text not null default '',
  goal_amount numeric(8,2) not null default 0 check (goal_amount >= 0),
  pin_hash    text not null default '',
  updated_at  timestamptz not null default now()
);

grant select, insert, update, delete on public.bonuses, public.family_settings to authenticated;
revoke all on public.bonuses, public.family_settings from anon;

alter table public.bonuses         enable row level security;
alter table public.family_settings enable row level security;

drop policy if exists "own bonuses" on public.bonuses;
create policy "own bonuses" on public.bonuses
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

drop policy if exists "own settings" on public.family_settings;
create policy "own settings" on public.family_settings
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

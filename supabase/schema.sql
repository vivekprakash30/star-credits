-- Star Credits database setup.
-- Paste this whole file into Supabase: SQL Editor -> New query -> Run.

create table if not exists public.days (
  user_id    uuid    not null default auth.uid() references auth.users (id) on delete cascade,
  day        date    not null,
  ba         int     not null default 0 check (ba between 0 and 12),
  exams      int     not null default 0 check (exams between 0 and 12),
  routine    boolean not null default false,
  discipline boolean not null default false,
  note       text    not null default '',
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);

create table if not exists public.payouts (
  id         bigint generated always as identity primary key,
  user_id    uuid    not null default auth.uid() references auth.users (id) on delete cascade,
  paid_on    date    not null default current_date,
  amount     numeric(8,2) not null check (amount > 0),
  created_at timestamptz not null default now()
);

-- Only signed-in users may use the tables at all; visitors get nothing.
grant select, insert, update, delete on public.days, public.payouts to authenticated;
revoke all on public.days, public.payouts from anon;

-- Privacy: a signed-in user can only see and change their own rows.
-- Visitors who are not signed in can see nothing.
alter table public.days    enable row level security;
alter table public.payouts enable row level security;

drop policy if exists "own days" on public.days;
create policy "own days" on public.days
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

drop policy if exists "own payouts" on public.payouts;
create policy "own payouts" on public.payouts
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- ---- Upgrade 2 (also in upgrade_2.sql) ----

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

-- ---- Upgrade 3 (also in upgrade_3.sql) ----

alter table public.days add column if not exists book     text not null default '';
alter table public.days add column if not exists read_min int  not null default 0;

alter table public.days drop constraint if exists days_read_min_check;
alter table public.days add constraint days_read_min_check check (read_min between 0 and 600);

grant usage on schema public to authenticated;
grant select, insert, update, delete
  on public.days, public.payouts, public.bonuses, public.family_settings
  to authenticated;
grant usage, select on all sequences in schema public to authenticated;

-- Make the new columns visible to the app right away.
notify pgrst, 'reload schema';

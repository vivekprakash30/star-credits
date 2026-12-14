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

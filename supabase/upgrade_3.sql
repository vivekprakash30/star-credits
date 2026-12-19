-- Star Credits upgrade 3: book reading (which book, how many minutes).
-- Paste this whole file into Supabase: SQL Editor -> New query -> Run.
-- Safe to run more than once. Also re-applies table permissions for signed-in users.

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

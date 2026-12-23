-- Run this once in Supabase: SQL Editor > paste > Run.
-- One row per goal, day, month, plan or review. Each person can reach only their own rows.
create table public.entries (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  list text not null check (list in ('goals', 'days', 'months', 'events', 'reviews')),
  id text not null check (length(id) <= 100),
  data jsonb not null,
  primary key (user_id, list, id)
);

alter table public.entries enable row level security;
revoke all on table public.entries from anon, authenticated;
grant select, insert, update, delete on table public.entries to authenticated;

create policy "Read own entries" on public.entries for select to authenticated
  using ((select auth.uid()) = user_id);
create policy "Add own entries" on public.entries for insert to authenticated
  with check ((select auth.uid()) = user_id);
create policy "Change own entries" on public.entries for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Delete own entries" on public.entries for delete to authenticated
  using ((select auth.uid()) = user_id);

-- Run this file once in the Supabase SQL Editor before the first deploy.
-- Goals are stored per authenticated user and protected with row-level security.

create table if not exists public.goals (
  id uuid primary key,
  user_id uuid not null default auth.uid()
    references auth.users (id) on delete cascade,
  title text not null,
  category text not null
    check (category in ('health', 'money', 'studies', 'work', 'personal')),
  tracking_type text not null
    check (tracking_type in ('habit', 'numericTarget', 'milestone', 'mixed')),
  motivation text,
  deadline date,
  target_value double precision,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  archived boolean not null default false
);

create index if not exists goals_user_active_idx
  on public.goals (user_id, archived, created_at desc);

alter table public.goals enable row level security;

drop policy if exists "Users manage their own goals" on public.goals;
create policy "Users manage their own goals"
  on public.goals
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

revoke all on table public.goals from anon;
grant select, insert, update, delete on table public.goals to authenticated;

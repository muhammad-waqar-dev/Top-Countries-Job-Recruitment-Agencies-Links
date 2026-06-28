-- ============================================================
--  Like-counter setup for the Job Agencies site
--  Run this once in: Supabase dashboard -> SQL Editor -> New query
-- ============================================================

-- 1) A single-row table that holds the global like count
create table if not exists public.site_stats (
  id    int    primary key default 1,
  likes bigint not null     default 0,
  constraint single_row check (id = 1)
);

insert into public.site_stats (id, likes)
values (1, 0)
on conflict (id) do nothing;

-- 2) Lock the table down with Row Level Security
alter table public.site_stats enable row level security;

-- Allow the public (anon) key to READ the count only
drop policy if exists "public read likes" on public.site_stats;
create policy "public read likes"
  on public.site_stats
  for select
  using (true);

-- NOTE: there is intentionally NO insert/update/delete policy,
-- so the anon key cannot write directly. All increments go through
-- the controlled function below.

-- 3) An atomic increment function (runs as owner, bypassing RLS safely)
create or replace function public.increment_likes()
returns bigint
language sql
security definer
set search_path = public
as $$
  update public.site_stats
     set likes = likes + 1
   where id = 1
  returning likes;
$$;

-- Let the anon (public) and logged-in keys CALL the function
grant execute on function public.increment_likes() to anon, authenticated;

-- ============================================================
--  Done. Now copy your Project URL + anon (public) key from
--  Project Settings -> API into index.html:
--     SUPABASE_URL      = "https://<your-ref>.supabase.co"
--     SUPABASE_ANON_KEY = "<your anon public key>"
-- ============================================================

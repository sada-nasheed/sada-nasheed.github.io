-- صدى: database setup. Paste all of this in Supabase > SQL Editor > New query, then Run.
create table if not exists public.nasheeds (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 120),
  artist text default '' check (char_length(artist) <= 80),
  cat text default 'other',
  topics text[] not null default '{}',
  moods text[] not null default '{}',
  links text[] not null default '{}',
  occasions text[] not null default '{}',
  url text not null check (url ~ '^https://' and char_length(url) <= 500),
  note text default '' check (char_length(note) <= 200),
  lyrics text default '' check (char_length(lyrics) <= 8000),
  created_at timestamptz not null default now(),
  updated_at timestamptz
);
create table if not exists public.submissions (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 120),
  artist text default '' check (char_length(artist) <= 80),
  cat text default 'other',
  topics text[] not null default '{}',
  moods text[] not null default '{}',
  links text[] not null default '{}',
  occasions text[] not null default '{}',
  url text not null check (url ~ '^https://' and char_length(url) <= 500),
  note text default '' check (char_length(note) <= 200),
  lyrics text default '' check (char_length(lyrics) <= 8000),
  target uuid references public.nasheeds(id) on delete set null,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  created_at timestamptz not null default now()
);
create table if not exists public.admins (user_id uuid primary key references auth.users(id) on delete cascade);

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.admins where user_id = auth.uid());
$$;

alter table public.nasheeds enable row level security;
alter table public.submissions enable row level security;
alter table public.admins enable row level security;

-- everyone reads the library; only admins change it
drop policy if exists "read nasheeds" on public.nasheeds;
create policy "read nasheeds" on public.nasheeds for select to anon, authenticated using (true);
drop policy if exists "admins insert nasheeds" on public.nasheeds;
create policy "admins insert nasheeds" on public.nasheeds for insert to authenticated with check (public.is_admin());
drop policy if exists "admins update nasheeds" on public.nasheeds;
create policy "admins update nasheeds" on public.nasheeds for update to authenticated using (public.is_admin()) with check (public.is_admin());
drop policy if exists "admins delete nasheeds" on public.nasheeds;
create policy "admins delete nasheeds" on public.nasheeds for delete to authenticated using (public.is_admin());

-- anyone can send a suggestion; only admins see and handle them
drop policy if exists "anyone submits" on public.submissions;
create policy "anyone submits" on public.submissions for insert to anon, authenticated with check (status = 'pending');
drop policy if exists "admins read submissions" on public.submissions;
create policy "admins read submissions" on public.submissions for select to authenticated using (public.is_admin());
drop policy if exists "admins update submissions" on public.submissions;
create policy "admins update submissions" on public.submissions for update to authenticated using (public.is_admin()) with check (public.is_admin());
drop policy if exists "admins delete submissions" on public.submissions;
create policy "admins delete submissions" on public.submissions for delete to authenticated using (public.is_admin());

drop policy if exists "admins see admins" on public.admins;
create policy "admins see admins" on public.admins for select to authenticated using (public.is_admin());

-- API access (needed when "Grant API access to new tables automatically" is off)
grant usage on schema public to anon, authenticated;
grant select on public.nasheeds to anon, authenticated;
grant insert, update, delete on public.nasheeds to authenticated;
grant insert on public.submissions to anon, authenticated;
grant select, update, delete on public.submissions to authenticated;
grant select on public.admins to authenticated;
grant execute on function public.is_admin() to anon, authenticated;

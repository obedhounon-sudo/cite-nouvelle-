-- Cité Nouvelle : schéma complet Supabase
-- Exécuter tout ce fichier dans Supabase > SQL Editor.

create table if not exists public.player_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  username text not null unique,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint player_profiles_username_format check (username ~ '^[A-Za-z0-9_]{3,18}$')
);

create table if not exists public.city_saves (
  user_id uuid primary key references auth.users(id) on delete cascade,
  save_data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.app_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null default 'admin' check (role in ('admin', 'super_admin')),
  created_at timestamptz not null default now()
);

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists player_profiles_updated_at on public.player_profiles;
create trigger player_profiles_updated_at before update on public.player_profiles
for each row execute function public.set_updated_at();

drop trigger if exists city_saves_updated_at on public.city_saves;
create trigger city_saves_updated_at before update on public.city_saves
for each row execute function public.set_updated_at();

alter table public.player_profiles enable row level security;
alter table public.city_saves enable row level security;
alter table public.app_admins enable row level security;

drop policy if exists "Users can read their own profile" on public.player_profiles;
create policy "Users can read their own profile" on public.player_profiles
for select to authenticated using (auth.uid() = user_id);

drop policy if exists "Users can create their own profile" on public.player_profiles;
create policy "Users can create their own profile" on public.player_profiles
for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "Users can update their own profile" on public.player_profiles;
create policy "Users can update their own profile" on public.player_profiles
for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users can read their own city save" on public.city_saves;
create policy "Users can read their own city save" on public.city_saves
for select to authenticated using (auth.uid() = user_id);

drop policy if exists "Users can create their own city save" on public.city_saves;
create policy "Users can create their own city save" on public.city_saves
for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "Users can update their own city save" on public.city_saves;
create policy "Users can update their own city save" on public.city_saves
for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own city save" on public.city_saves;
create policy "Users can delete their own city save" on public.city_saves
for delete to authenticated using (auth.uid() = user_id);

drop policy if exists "Admins can view own status" on public.app_admins;
create policy "Admins can view own status" on public.app_admins
for select to authenticated using (auth.uid() = user_id);

grant select, insert, update, delete on public.player_profiles to authenticated;
grant select, insert, update, delete on public.city_saves to authenticated;
grant select on public.app_admins to authenticated;

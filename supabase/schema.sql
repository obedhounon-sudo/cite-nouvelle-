
-- Table des administrateurs de Cité Nouvelle
create table if not exists public.app_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null default 'admin'
    check (role in ('admin', 'super_admin')),
  created_at timestamptz not null default now()
);

alter table public.app_admins enable row level security;

-- Chaque administrateur peut uniquement consulter son propre statut
create policy "Admins can view own status"
on public.app_admins
for select
to authenticated
using (auth.uid() = user_id);

grant select on public.app_admins to authenticated;

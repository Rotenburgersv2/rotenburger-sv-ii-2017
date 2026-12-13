-- Referenz für die gemeinsame App-Zustandstabelle im bereits eingerichteten Supabase-Projekt.
-- Die Migration wurde dort bereits ausgeführt.
create table if not exists public.team_app_state (
  team_id uuid primary key references public.teams(id) on delete cascade,
  state jsonb not null default '{}'::jsonb,
  updated_by uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now()
);
alter table public.team_app_state enable row level security;
create policy "trainers read app state" on public.team_app_state
  for select to authenticated using (public.is_team_staff(team_id));
create policy "trainers insert app state" on public.team_app_state
  for insert to authenticated with check (public.is_team_staff(team_id) and updated_by=auth.uid());
create policy "trainers update app state" on public.team_app_state
  for update to authenticated using (public.is_team_staff(team_id))
  with check (public.is_team_staff(team_id) and updated_by=auth.uid());
grant select, insert, update on public.team_app_state to authenticated;

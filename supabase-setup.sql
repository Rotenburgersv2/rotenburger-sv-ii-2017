-- Elternzugänge für Rotenburger SV II 2017
-- Bereits im verbundenen Supabase-Projekt ausgeführt.
-- Die Eltern erhalten ausschließlich Zugriff auf den veröffentlichten Eltern-Snapshot
-- und die Elternbox. team_app_state bleibt Trainer-only.

create table if not exists public.team_parent_invites (
  id uuid primary key default gen_random_uuid(), team_id uuid not null references public.teams(id) on delete cascade,
  email text not null, player_key text not null, player_name text not null, code_hash text not null unique,
  expires_at timestamptz not null default (now() + interval '14 days'),
  used_by uuid references auth.users(id) on delete set null, created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);
create table if not exists public.team_parent_links (
  team_id uuid not null references public.teams(id) on delete cascade, user_id uuid not null references auth.users(id) on delete cascade,
  player_key text not null, player_name text not null, created_at timestamptz not null default now(),
  primary key(team_id,user_id,player_key)
);
create table if not exists public.team_parent_state (
  team_id uuid primary key references public.teams(id) on delete cascade, state jsonb not null default '{}'::jsonb,
  updated_by uuid references auth.users(id) on delete set null, updated_at timestamptz not null default now()
);
create table if not exists public.team_parent_box (
  id uuid primary key default gen_random_uuid(), team_id uuid not null references public.teams(id) on delete cascade,
  author_id uuid references auth.users(id) on delete set null, anonymous boolean not null default false,
  title text not null, body text not null, status text not null default 'Neu', created_at timestamptz not null default now()
);
create table if not exists public.team_parent_box_votes (
  entry_id uuid not null references public.team_parent_box(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade, created_at timestamptz not null default now(),
  primary key(entry_id,user_id)
);

alter table public.team_parent_invites enable row level security;
alter table public.team_parent_links enable row level security;
alter table public.team_parent_state enable row level security;
alter table public.team_parent_box enable row level security;
alter table public.team_parent_box_votes enable row level security;

drop policy if exists "staff manage parent invites" on public.team_parent_invites;
create policy "staff manage parent invites" on public.team_parent_invites for all to authenticated
using (public.is_team_staff(team_id)) with check (public.is_team_staff(team_id) and created_by=auth.uid());
drop policy if exists "parents read own child links" on public.team_parent_links;
create policy "parents read own child links" on public.team_parent_links for select to authenticated using (user_id=auth.uid());
drop policy if exists "staff read parent links" on public.team_parent_links;
create policy "staff read parent links" on public.team_parent_links for select to authenticated using (public.is_team_staff(team_id));
drop policy if exists "team members read parent state" on public.team_parent_state;
create policy "team members read parent state" on public.team_parent_state for select to authenticated using (public.is_team_member(team_id));
drop policy if exists "staff write parent state" on public.team_parent_state;
create policy "staff write parent state" on public.team_parent_state for all to authenticated using (public.is_team_staff(team_id)) with check (public.is_team_staff(team_id) and updated_by=auth.uid());
drop policy if exists "team members read parent box" on public.team_parent_box;
create policy "team members read parent box" on public.team_parent_box for select to authenticated using (public.is_team_member(team_id));
drop policy if exists "parents submit parent box" on public.team_parent_box;
create policy "parents submit parent box" on public.team_parent_box for insert to authenticated with check (public.is_team_member(team_id) and author_id=auth.uid());
drop policy if exists "staff moderate parent box" on public.team_parent_box;
create policy "staff moderate parent box" on public.team_parent_box for update to authenticated using (public.is_team_staff(team_id)) with check (public.is_team_staff(team_id));
drop policy if exists "team members read parent box votes" on public.team_parent_box_votes;
create policy "team members read parent box votes" on public.team_parent_box_votes for select to authenticated using (exists(select 1 from public.team_parent_box b where b.id=entry_id and public.is_team_member(b.team_id)));
drop policy if exists "users vote once on parent box" on public.team_parent_box_votes;
create policy "users vote once on parent box" on public.team_parent_box_votes for insert to authenticated with check (user_id=auth.uid() and exists(select 1 from public.team_parent_box b where b.id=entry_id and public.is_team_member(b.team_id)));
drop policy if exists "users remove own parent box vote" on public.team_parent_box_votes;
create policy "users remove own parent box vote" on public.team_parent_box_votes for delete to authenticated using (user_id=auth.uid());

create or replace function public.claim_team_parent_invite(p_code text)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare v_inv public.team_parent_invites%rowtype; v_email text; v_uid uuid := auth.uid();
begin
  if v_uid is null then raise exception 'Bitte zuerst anmelden.'; end if;
  select lower(email) into v_email from auth.users where id=v_uid;
  if v_email is null then raise exception 'E-Mail-Adresse konnte nicht geprüft werden.'; end if;
  select * into v_inv from public.team_parent_invites
    where code_hash=encode(extensions.digest(convert_to(upper(trim(p_code)), 'UTF8'),'sha256'),'hex')
      and used_by is null and expires_at > now() for update;
  if not found then raise exception 'Einladungscode ungültig, abgelaufen oder bereits verwendet.'; end if;
  if lower(v_inv.email) <> v_email then raise exception 'Diese Einladung ist für eine andere E-Mail-Adresse bestimmt.'; end if;
  insert into public.team_memberships(team_id,user_id,role) values(v_inv.team_id,v_uid,'parent') on conflict(team_id,user_id) do nothing;
  insert into public.team_parent_links(team_id,user_id,player_key,player_name) values(v_inv.team_id,v_uid,v_inv.player_key,v_inv.player_name) on conflict do nothing;
  update public.team_parent_invites set used_by=v_uid where id=v_inv.id;
  return jsonb_build_object('team_id',v_inv.team_id,'player_name',v_inv.player_name);
end; $$;
revoke all on function public.claim_team_parent_invite(text) from public, anon;
grant execute on function public.claim_team_parent_invite(text) to authenticated;

grant select,insert,update,delete on public.team_parent_box, public.team_parent_box_votes to authenticated;
grant select on public.team_parent_links, public.team_parent_state to authenticated;
grant select,insert,update,delete on public.team_parent_invites to authenticated;
grant insert,update,delete on public.team_parent_state to authenticated;

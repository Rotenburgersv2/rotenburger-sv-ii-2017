-- Einmalig im Supabase SQL Editor ausführen.
-- Vorher DEIN-TEAM-CODE und DEIN-TRAINER-CODE in der letzten Zeile durch eure eigenen langen, zufälligen Codes ersetzen.
create table if not exists team_data (code text primary key, data jsonb not null, updated_at timestamptz not null default now());
create table if not exists team_inputs (id text primary key, code text not null, kind text not null, payload jsonb not null, created_at timestamptz not null default now());
create table if not exists team_admin (code text primary key, admin_code text not null);
alter table team_data enable row level security;
alter table team_inputs enable row level security;
alter table team_admin enable row level security;
create or replace function rsv_header(k text) returns text language sql stable as $$ select (current_setting('request.headers', true)::json) ->> k $$;
create or replace function rsv_is_admin(c text) returns boolean language sql stable security definer set search_path = public as $$ select exists (select 1 from team_admin a where a.code = c and a.admin_code = rsv_header('x-admin-code')) $$;
create policy rsv_data_read on team_data for select using (code = rsv_header('x-team-code'));
create policy rsv_data_insert on team_data for insert with check (code = rsv_header('x-team-code') and rsv_is_admin(code));
create policy rsv_data_update on team_data for update using (code = rsv_header('x-team-code') and rsv_is_admin(code)) with check (code = rsv_header('x-team-code') and rsv_is_admin(code));
create policy rsv_inputs_read on team_inputs for select using (code = rsv_header('x-team-code'));
create policy rsv_inputs_insert on team_inputs for insert with check (code = rsv_header('x-team-code'));
insert into team_admin (code, admin_code) values ('DEIN-TEAM-CODE', 'DEIN-TRAINER-CODE') on conflict (code) do update set admin_code = excluded.admin_code;

-- Urzeit-Wacht: Online-Speicher für Spielstände (Name + 4-stellige PIN)
-- Einmal im Supabase-Projekt unter „SQL Editor“ einfügen und auf „Run“ klicken.
-- Die Tabelle ist von außen NICHT lesbar; das Spiel greift nur über die drei Funktionen unten zu.
-- Die PIN wird nur verschlüsselt (bcrypt) gespeichert. Nach 5 falschen PINs ist der Name 15 Minuten gesperrt.

create schema if not exists extensions;
create extension if not exists pgcrypto with schema extensions;

create table if not exists public.uw_players (
  name_key     text primary key,              -- Name in Kleinbuchstaben (jeder Name nur einmal)
  name         text not null,                 -- Name wie eingegeben
  pin_hash     text not null,                 -- verschlüsselte PIN
  avatar       int  not null default 0,       -- Profilbild 0–21
  data         jsonb not null default '{}'::jsonb,  -- Spielstand
  updated      bigint not null default 0,     -- Zeitpunkt des Spielstands (ms)
  fails        int  not null default 0,       -- falsche PINs in Folge
  locked_until timestamptz,
  created_at   timestamptz not null default now()
);
alter table public.uw_players enable row level security;
revoke all on public.uw_players from public;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'anon') then execute 'revoke all on public.uw_players from anon'; end if;
  if exists (select 1 from pg_roles where rolname = 'authenticated') then execute 'revoke all on public.uw_players from authenticated'; end if;
end $$;

-- Hilfsfunktion: PIN prüfen (mit Sperre nach 5 Fehlversuchen)
create or replace function public.uw_check(k text, p_pin text)
returns text language plpgsql security definer set search_path = public, extensions as $$
declare r public.uw_players;
begin
  select * into r from public.uw_players where name_key = k for update;
  if not found then return 'unknown'; end if;
  if r.locked_until is not null and r.locked_until > now() then return 'locked'; end if;
  if r.pin_hash = extensions.crypt(p_pin, r.pin_hash) then
    update public.uw_players set fails = 0, locked_until = null where name_key = k;
    return 'ok';
  end if;
  update public.uw_players
     set fails = r.fails + 1,
         locked_until = case when r.fails + 1 >= 5 then now() + interval '15 minutes' else null end
   where name_key = k;
  return 'pin';
end $$;

-- Neues Profil anlegen
create or replace function public.uw_register(p_name text, p_pin text, p_avatar int, p_data jsonb, p_updated bigint)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare n text := btrim(coalesce(p_name, '')); k text := lower(btrim(coalesce(p_name, '')));
begin
  if char_length(n) < 3 or char_length(n) > 12 or n !~ '^[A-Za-z0-9ÄÖÜäöüß _-]+$' then
    return jsonb_build_object('ok', false, 'err', 'name'); end if;
  if coalesce(p_pin, '') !~ '^[0-9]{4}$' then return jsonb_build_object('ok', false, 'err', 'pin'); end if;
  if octet_length(coalesce(p_data, '{}'::jsonb)::text) > 200000 then return jsonb_build_object('ok', false, 'err', 'big'); end if;
  if exists (select 1 from public.uw_players where name_key = k) then return jsonb_build_object('ok', false, 'err', 'taken'); end if;
  insert into public.uw_players (name_key, name, pin_hash, avatar, data, updated)
  values (k, n, extensions.crypt(p_pin, extensions.gen_salt('bf')), greatest(0, least(21, coalesce(p_avatar, 0))),
          coalesce(p_data, '{}'::jsonb), coalesce(p_updated, 0));
  return jsonb_build_object('ok', true, 'name', n);
exception when unique_violation then
  return jsonb_build_object('ok', false, 'err', 'taken');
end $$;

-- Anmelden: liefert Name, Profilbild und Spielstand
create or replace function public.uw_login(p_name text, p_pin text)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare k text := lower(btrim(coalesce(p_name, ''))); c text; r public.uw_players;
begin
  c := public.uw_check(k, coalesce(p_pin, ''));
  if c <> 'ok' then return jsonb_build_object('ok', false, 'err', c); end if;
  select * into r from public.uw_players where name_key = k;
  return jsonb_build_object('ok', true, 'name', r.name, 'avatar', r.avatar, 'data', r.data, 'updated', r.updated);
end $$;

-- Spielstand speichern (ein älterer Stand überschreibt nie einen neueren)
create or replace function public.uw_save(p_name text, p_pin text, p_avatar int, p_data jsonb, p_updated bigint)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare k text := lower(btrim(coalesce(p_name, ''))); c text; r public.uw_players;
begin
  if octet_length(coalesce(p_data, '{}'::jsonb)::text) > 200000 then return jsonb_build_object('ok', false, 'err', 'big'); end if;
  c := public.uw_check(k, coalesce(p_pin, ''));
  if c <> 'ok' then return jsonb_build_object('ok', false, 'err', c); end if;
  select * into r from public.uw_players where name_key = k;
  if coalesce(p_updated, 0) < r.updated then
    return jsonb_build_object('ok', false, 'err', 'older', 'avatar', r.avatar, 'data', r.data, 'updated', r.updated);
  end if;
  update public.uw_players
     set data = coalesce(p_data, '{}'::jsonb), avatar = greatest(0, least(21, coalesce(p_avatar, r.avatar))), updated = coalesce(p_updated, 0)
   where name_key = k;
  return jsonb_build_object('ok', true);
end $$;

-- Nur die drei Funktionen sind von außen aufrufbar, die Hilfsfunktion nicht.
revoke all on function public.uw_check(text, text) from public;
revoke all on function public.uw_register(text, text, int, jsonb, bigint) from public;
revoke all on function public.uw_login(text, text) from public;
revoke all on function public.uw_save(text, text, int, jsonb, bigint) from public;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'anon') then
    execute 'revoke all on function public.uw_check(text, text) from anon, authenticated';
    execute 'grant execute on function public.uw_register(text, text, int, jsonb, bigint) to anon, authenticated';
    execute 'grant execute on function public.uw_login(text, text) to anon, authenticated';
    execute 'grant execute on function public.uw_save(text, text, int, jsonb, bigint) to anon, authenticated';
  end if;
end $$;

-- ===== v0.40: Profilnamen ändern =====
create or replace function public.uw_rename(p_name text, p_pin text, p_new text)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare k text := lower(btrim(coalesce(p_name, '')));
        n text := btrim(coalesce(p_new, ''));
        nk text := lower(btrim(coalesce(p_new, '')));
        c text;
begin
  if char_length(n) < 3 or char_length(n) > 12 or n !~ '^[A-Za-z0-9ÄÖÜäöüß _-]+$' then
    return jsonb_build_object('ok', false, 'err', 'name'); end if;
  c := public.uw_check(k, coalesce(p_pin, ''));
  if c <> 'ok' then return jsonb_build_object('ok', false, 'err', c); end if;
  if nk <> k and exists (select 1 from public.uw_players where name_key = nk) then
    return jsonb_build_object('ok', false, 'err', 'taken'); end if;
  update public.uw_players set name_key = nk, name = n where name_key = k;
  return jsonb_build_object('ok', true, 'name', n);
exception when unique_violation then
  return jsonb_build_object('ok', false, 'err', 'taken');
end $$;

revoke all on function public.uw_rename(text, text, text) from public;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'anon') then
    execute 'grant execute on function public.uw_rename(text, text, text) to anon, authenticated';
  end if;
end $$;

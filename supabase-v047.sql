-- Urzeit-Wacht v0.47: Endlos-Rangliste + Freunde suchen
-- Einmal im Supabase-Projekt unter „SQL Editor“ einfügen und auf „Run“ klicken.
-- Nutzt die Funktion uw_check aus supabase-setup.sql (PIN-Prüfung mit Sperre).

-- Bestwerte im Endlos-Modus (je Spieler, Map, Schwierigkeit, allein/online)
create table if not exists public.uw_scores (
  name_key  text not null,
  map       int  not null,
  diff      int  not null,
  mp        boolean not null default false,
  round     int  not null default 0,
  minis     int  not null default 0,
  updated   timestamptz not null default now(),
  primary key (name_key, map, diff, mp)
);
alter table public.uw_scores enable row level security;
revoke all on public.uw_scores from public;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'anon') then execute 'revoke all on public.uw_scores from anon, authenticated'; end if;
end $$;

-- Ergebnis eintragen (nur mit richtiger PIN; ein schlechteres Ergebnis überschreibt nie ein besseres). Liefert den eigenen Platz.
create or replace function public.uw_submit_score(p_name text, p_pin text, p_map int, p_diff int, p_mp boolean, p_round int, p_minis int)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare k text := lower(btrim(coalesce(p_name, ''))); c text; rk int; best int;
begin
  if p_map is null or p_map < 0 or p_map > 50 or p_diff is null or p_diff < 0 or p_diff > 2 then return jsonb_build_object('ok', false, 'err', 'bad'); end if;
  if p_round is null or p_round < 1 or p_round > 2000 or p_minis is null or p_minis < 0 or p_minis > p_round / 5 + 1 then return jsonb_build_object('ok', false, 'err', 'bad'); end if;
  c := public.uw_check(k, coalesce(p_pin, ''));
  if c <> 'ok' then return jsonb_build_object('ok', false, 'err', c); end if;
  insert into public.uw_scores (name_key, map, diff, mp, round, minis, updated)
  values (k, p_map, p_diff, coalesce(p_mp, false), p_round, p_minis, now())
  on conflict (name_key, map, diff, mp) do update
    set round = greatest(uw_scores.round, excluded.round),
        minis = case when excluded.round > uw_scores.round then excluded.minis else uw_scores.minis end,
        updated = case when excluded.round > uw_scores.round then now() else uw_scores.updated end;
  select round into best from public.uw_scores where name_key = k and map = p_map and diff = p_diff and mp = coalesce(p_mp, false);
  select count(*) + 1 into rk from public.uw_scores where map = p_map and diff = p_diff and mp = coalesce(p_mp, false) and round > best;
  return jsonb_build_object('ok', true, 'rank', rk, 'best', best);
end $$;

-- Top 10 einer Map/Schwierigkeit (Name, Profilbild, Runde, Mini-Bosse)
create or replace function public.uw_top(p_map int, p_diff int, p_mp boolean)
returns jsonb language sql security definer set search_path = public as $$
  select coalesce(jsonb_agg(x order by x.round desc, x.updated asc), '[]'::jsonb) from (
    select p.name, p.avatar, s.round, s.minis, s.updated
      from public.uw_scores s join public.uw_players p on p.name_key = s.name_key
     where s.map = p_map and s.diff = p_diff and s.mp = coalesce(p_mp, false)
     order by s.round desc, s.updated asc limit 10) x;
$$;

-- Freund über seinen Freundes-Code finden (liefert nur Name und Profilbild)
create or replace function public.uw_friend(p_code text)
returns jsonb language sql security definer set search_path = public as $$
  select coalesce((select jsonb_build_object('ok', true, 'name', name, 'avatar', avatar)
                     from public.uw_players where data->>'fc' = upper(btrim(coalesce(p_code, ''))) limit 1),
                  jsonb_build_object('ok', false, 'err', 'unknown'));
$$;

revoke all on function public.uw_submit_score(text, text, int, int, boolean, int, int) from public;
revoke all on function public.uw_top(int, int, boolean) from public;
revoke all on function public.uw_friend(text) from public;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'anon') then
    execute 'grant execute on function public.uw_submit_score(text, text, int, int, boolean, int, int) to anon, authenticated';
    execute 'grant execute on function public.uw_top(int, int, boolean) to anon, authenticated';
    execute 'grant execute on function public.uw_friend(text) to anon, authenticated';
  end if;
end $$;

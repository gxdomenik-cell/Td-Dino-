-- Urzeit-Wacht: Profilnamen ändern (v0.40)
-- Einmal im Supabase-Projekt unter „SQL Editor“ einfügen und auf „Run“ klicken.
-- Prüft zuerst die PIN, dann ob der neue Name frei ist, und benennt um. Spielstand, PIN und Profilbild bleiben.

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

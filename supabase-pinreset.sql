-- Urzeit-Wacht: PIN eines Spielers zurücksetzen (v0.53, nur für Sandra)
-- 1) Einmal im Supabase-Projekt unter „SQL Editor“ einfügen und auf „Run“ klicken (legt die Funktion an).
-- 2) Danach im SQL Editor z. B. ausführen:
--      select uw_admin_setpin('Mia', '1234');
--    → setzt für den Spieler „Mia“ die neue PIN 1234 (Spielstand, Name und Bild bleiben).
--
-- Sicherheit: Die Funktion ist NICHT über das Spiel oder das Internet aufrufbar (kein Recht für anon/authenticated),
-- nur im SQL Editor deines Supabase-Kontos. Die alte PIN wird nie angezeigt – sie ist verschlüsselt und kann
-- nicht ausgelesen werden. Eine Sperre nach falschen PINs wird beim Zurücksetzen aufgehoben.

create or replace function public.uw_admin_setpin(p_name text, p_newpin text)
returns text language plpgsql security definer set search_path = public, extensions as $$
declare k text := lower(btrim(coalesce(p_name, '')));
begin
  if coalesce(p_newpin, '') !~ '^[0-9]{4}$' then
    return 'Die neue PIN muss genau 4 Ziffern haben.';
  end if;
  update public.uw_players
     set pin_hash = extensions.crypt(p_newpin, extensions.gen_salt('bf')), fails = 0, locked_until = null
   where name_key = k;
  if not found then return 'Kein Spieler mit dem Namen „' || btrim(coalesce(p_name, '')) || '“ gefunden.'; end if;
  return 'PIN für „' || (select name from public.uw_players where name_key = k) || '“ wurde geändert.';
end $$;

revoke all on function public.uw_admin_setpin(text, text) from public;
do $$ begin
  if exists (select 1 from pg_roles where rolname = 'anon') then
    execute 'revoke all on function public.uw_admin_setpin(text, text) from anon';
  end if;
  if exists (select 1 from pg_roles where rolname = 'authenticated') then
    execute 'revoke all on function public.uw_admin_setpin(text, text) from authenticated';
  end if;
end $$;

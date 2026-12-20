-- Urzeit-Wacht: Übersicht aller Spieler (nur lesen, ändert nichts)
-- Im Supabase-Projekt unter „SQL Editor“ einfügen und auf „Run“ klicken.
-- Die PIN wird nicht angezeigt (sie ist verschlüsselt gespeichert und nicht lesbar).

select
  name                                                                   as "Name",
  nullif(data->>'xp','')::numeric::int                                   as "EP",
  coalesce(nullif(data->>'lvl','')::int, null)                           as "Level (neu)",
  nullif(data->>'bones','')::numeric::int                                as "Knochen",
  (select count(*) from jsonb_each(coalesce(data->'best','{}'::jsonb)) b
     where b.value->>'w' = 'true')                                       as "Maps gewonnen",
  (select count(*) from jsonb_object_keys(coalesce(data->'unl','{}'::jsonb)))  as "Truppen freigeschaltet",
  (select string_agg(h, ', ') from jsonb_object_keys(coalesce(data->'heroes','{}'::jsonb)) h) as "Helden",
  nullif(data->'st'->>'kills','')::numeric::int                          as "Dinos besiegt",
  nullif(data->'st'->>'games','')::numeric::int                          as "Spiele",
  nullif(data->'st'->>'wins','')::numeric::int                           as "Siege",
  to_char(to_timestamp(updated / 1000.0) at time zone 'Europe/Berlin', 'DD.MM.YYYY HH24:MI') as "Zuletzt gespeichert",
  to_char(created_at at time zone 'Europe/Berlin', 'DD.MM.YYYY')         as "Angemeldet seit"
from public.uw_players
order by "EP" desc nulls last;

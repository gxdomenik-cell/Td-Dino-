# Urzeit-Wacht – Projektübergabe

Stand: 22.12.2026 · Version 0.53 · Arbeitstitel „Urzeit-Wacht“

Tower-Defense-Spiel in 2D-Pixel-Art: Ein Steinzeit-Stamm verteidigt sein Dorf gegen Dinosaurier. Das ganze Spiel ist **eine einzige Datei `index.html`** (HTML + CSS + JavaScript, keine Build-Tools) und läuft über **GitHub Pages**, auf Handy und PC.

Sprache für Spiel, Texte und Kommunikation mit Sandra: **Deutsch**.

## Links

- **Spiel online (GitHub Pages, läuft):** https://gxdomenik-cell.github.io/Td-Dino-/ – jeder Push auf `main` aktualisiert die Seite nach etwa einer Minute.
- Spiel zum Testen (Claude-Artefakt): https://claude.ai/artifact/TuRD1xDP5rfnM5pFXF2KqU
- Spielkonzept (Claude-Doc): https://claude.ai/artifact/AQi8WpAPnFVkRdSmh3UMeb – **teilweise veraltet**, siehe unten. Bei Widersprüchen gilt diese Datei.

## Dateien

| Datei | Inhalt |
| --- | --- |
| `index.html` | das komplette Spiel, Version 0.53 |
| `CLAUDE.md` | diese Übergabe |
| `supabase-setup.sql` | Einrichtung des Online-Speichers (einmal im Supabase-SQL-Editor ausführen) |
| `version.json` | aktuelle Versionsnummer; laufende Spiele prüfen sie alle 3 Minuten und laden ein Update von selbst (v0.43) |
| `level-wand.png` | Übersicht: Startcharaktere und ab welchem Stammes-Level welche Truppe/welcher Held kaufbar ist (v0.41) |
| `supabase-v047.sql` | Nachtrag v0.47: Endlos-Rangliste (`uw_scores`, `uw_submit_score`, `uw_top`) + Freund per Code finden (`uw_friend`) – **einmal ausführen** |
| `supabase-players.sql` | Übersicht aller Spieler für Sandra (nur lesen: Name, EP, Level, Knochen, Maps, Truppen, Helden …) |
| `supabase-pinreset.sql` | Nachtrag: Funktion `uw_admin_setpin(name, neue_pin)` – Sandra setzt im SQL Editor eine neue PIN für einen Spieler (Spielstand bleibt, Sperre wird aufgehoben). Nur im SQL Editor aufrufbar, nicht aus dem Spiel/Internet. **Einmal ausführen.** |
| `supabase-rename.sql` | Nachtrag v0.40: Funktion `uw_rename` zum Umbenennen (einmal ausführen; steht auch am Ende von `supabase-setup.sql`) |
| `manifest.webmanifest`, `icon-32/64/180/192/512.png` | App-Icon und App-Beschreibung (v0.29): „Zum Home-Bildschirm“ startet das Spiel als Vollbild-App |

**Bei JEDEM Update (seit v0.43, Sandras Wunsch):** in `index.html` `VER` erhöhen und in `NEWS[VER]` 2–4 kurze Stichpunkte eintragen (erscheinen einmal als Fenster „NEUE VERSION x!“), `<span id="verno">` anpassen und **`version.json` auf dieselbe Nummer setzen** – sonst laden laufende Spiele das Update nicht von selbst.

Veröffentlichen: `index.html` ins Hauptverzeichnis des Repos, dann unter Settings → Pages den Branch `main` und den Ordner `/ (root)` wählen.

## Entscheidungen von Sandra (fest)

0. **Balance macht Sandra selbst (seit v0.38, fest):** Keine eigenen Stärke-/Balance-Tests mehr (keine Bot-Durchläufe, um Schwierigkeit oder Truppenstärke zu beurteilen). Sandra testet und sagt ihre Meinung; Claude ändert Werte nur auf ihre Ansage und fragt nach ihrer Einschätzung. Reine Funktionstests (läuft ohne Fehler) sind weiter erlaubt. Die älteren Bot-Ergebnisse in dieser Datei sind überholt – laut Sandra kam man mit 5 Truppen bis Runde 30 und Bauern waren viel zu stark.

1. **Thema:** Steinzeit-Menschen gegen Dinosaurier. Recherche ergab: Mittelalter gegen Dinos ist frisch und im Trend; Sandra hat Steinzeit gegen Dinos gewählt.
2. **2D statt 3D**, Pixel-Art im jetzigen Stil (Figuren aus Pixel-Zeichenketten mit dunkler Umrandung). Dieser Stil soll für alle Figuren und Dinos bleiben.
3. **Maps nach Schwierigkeit**, markiert mit Sternen:

   | Nr. | Map | Schwierigkeit | Markierung | Wege |
   | --- | --- | --- | --- | --- |
   | 1 | Dünental | Leicht | 1 goldener Stern | 1 Eingang |
   | 2 | Wasserstelle in der Wüste | Mittel | 2 goldene Sterne | 1 Eingang, rund um die Oase |
   | 3 | Wald | Schwer | 3 goldene Sterne | 2 Eingänge, treffen sich |
   | 4 | Vulkan | Sehr schwer | 4 goldene Sterne | 1 Eingang, Steinbrücke über Lava |
   | 5 | Eiszeit-Gletscher | Extrem | großer roter, pulsierender Stern | 2 Eingänge |

4. **Held (seit v0.23):** Der gewählte Held (Grok, Kira, Bruk oder Lira, **rot umrandet**) wird **nicht mehr gesteuert**, sondern wie eine Truppe **platziert** (Sandras Wunsch): er steht **ganz oben in der Truppen-Leiste** (gratis, einmal pro Map) und bleibt dann fest stehen. Lira darf auch auf Wasser/Lava stehen.
5. **Fünf Truppen**, die der Spieler mit Gold platziert:

   | Truppe | Kosten | Verhalten |
   | --- | --- | --- |
   | Bogenschütze | 60 | auf Holz-Hochstand, 1 Pfeil/Sek., 1 Schaden, Reichweite 48 px (3 Felder), zielt auf den vordersten Dino |
   | Bauer | 50 | auf Feld, erntet alle 6 Sek. 10 Goldmünzen, kämpft nicht |
   | Steinwerfer | 90 | auf Steinhaufen, Stein alle 2 Sek., 2 Flächenschaden (Radius 14 px), Reichweite 40 px |
   | Schwertkämpfer | 70 | Steinschwert, Schlag alle 0,7 Sek., 2 Schaden, Reichweite 26 px, muss direkt am Weg stehen |
   | Dino-Reiter | 120 | Stall nahe am Weg; Reiter reitet zum Weg und dann rückwärts Richtung Eingang, rammt den ersten Dino (6 Schaden) und verschwindet; neuer Reiter nach 8 Sek. |

6. **Startbildschirm** mit PLAY, danach **Ladebildschirm** (bis Schrift und alle Maps gezeichnet sind), beim ersten Mal **Anmeldefenster** (siehe 27), dann **Stamm-Hauptmenü wie BTD 6** (siehe 17), dann **Map-Auswahl** (ZURÜCK führt ins Hauptmenü), dann **Map-Ladebildschirm** (bis die Map gezeichnet ist), dann das Spiel. Im Spiel führt MENÜ zurück zur Auswahl. Alle Wechsel mit weicher Überblendung.
7. **Spielansicht wie BTD 6, echtes Vollbild:** Die Karte füllt den ganzen Bildschirm ohne Rand (Hochkant, Quer, PC): das Gelände wird bis an den Bildschirmrand weitergezeichnet, die Wege kommen vom echten Rand. Nach PLAY schaltet das Spiel in Browser-Vollbild (wo der Browser es erlaubt; iPhone-Safari kann das nicht). Die Truppen-Leiste **schiebt sich über die Karte**, die Karte bleibt stehen (das Verschieben aus v0.9 wollte Sandra nicht); sie ist zu Beginn zu (siehe 28). Anzeige-Leiste siehe 22 und 28. Unten rechts ein **runder Knopf**, der die **Truppen-Leiste von der Seite** einblendet (2 Spalten). Truppen werden per Drag & Drop aus der Leiste auf die Karte gezogen; beim Ziehen klappt die Leiste zu.
8. **Dorf mit Lebensbalken:** Die Höhle hat 20 Leben (Balken über der Höhle). Jeder Dino, der ankommt, kostet Leben (große mehr). Bei 0: „Das Dorf ist gefallen“ mit NOCHMAL / MAP-AUSWAHL.
9. **Dino-Liste je Welt** (Welt = Map, Reihenfolge wie oben):

   | Welt | Dinos | Boss | Flieger |
   | --- | --- | --- | --- |
   | 1 Dünental | Dodo, Gallimimus, Compsognathus, Parasaurolophus | Raptor | – |
   | 2 Oase | Iguanodon, Utahraptor, Dilophosaurus, Triceratops | Deinosuchus | Argentavis (Vogel) |
   | 3 Wald | Ankylosaurus, Brachiosaurus, Brontosaurus, Argentinosaurus | T-Rex | – |
   | 4 Vulkan | Spinosaurus, Giganotosaurus, Therizinosaurus, Yutyrannus | ~~Indominus Rex~~ → eigener Hybrid-Boss **Glutzahn-Rex** (fest) | Quetzalcoatlus |
   | 5 Gletscher | Carnotaurus, Allosaurus, Majungasaurus, Ceratosaurus | ~~D-Rex~~ → eigener Eis-Hybrid **Frostzahn-Rex** (fest, eisblau mit Kristallstacheln) | – |

   **Easter Egg „Nachtstachel“ (fest, v0.11):** eigener Skorpion-Hybrid (dunkellila, erhobener Skorpionschwanz mit grün leuchtendem Giftstachel, Scheren, grüne Augen) statt „Scorpius Rex“. Taucht nur in einer **geheimen Runde 31 nach Welt 5** auf: Nach Runde 30 kommt statt Sieg die Ansage „GEHEIME RUNDE! ???“ (HUD: „RUNDE ???“). Besiegt man ihn: Sieg-Bildschirm **„LEGENDÄR!“** (lila). Kommt er durch, kostet das keine Leben: „Das Dorf ist gerettet! Der geheime Nachtstachel ist entkommen …“. Leben: 350 × Rundenstärke × Boss-Faktor (≈ 2240).

   Sandra hat die Namen frei geschrieben (z. B. „Galluminus“, „Konsupknatus“, „Parasaurus“, „Dypholosaurus“, „Gigantosaurus“, „Therozinosaurus“, „Quetzel“, „Carnotosaurus“); oben stehen die richtigen Namen.
   **Indominus Rex, D-Rex (Distortus Rex) und Scorpius Rex sind erfundene Figuren aus den Jurassic-World-Filmen und -Serien und dürfen nicht ins Spiel.** Stattdessen eigene Hybrid-Dinos mit eigenem Namen und Aussehen. Welt 4 hat den **Glutzahn-Rex** (dunkel mit glühenden Streifen, Hörnern und roten Augen), Welt 5 den **Frostzahn-Rex** – beide Namen hat Sandra bestätigt. Für das Easter Egg braucht es noch einen eigenen Namen.

10. **Alle Dinos folgen immer dem Weg**, auch die Flieger (sie fliegen über dem Weg).
11. **Pop-ups sind kurz:** Hinweise, die im Spiel auftauchen (Flieger, Boss, Fehler, Start-Hinweis), verschwinden nach **0,5 Sek., lange höchstens nach 1 Sek.** (`POP_MIN`, `POP_MAX`, `popDur`). Texte deshalb sehr knapp halten.
12. **Info-Fenster beim Antippen einer platzierten Truppe, kompakt ohne Scrollen:** Kopfzeile mit Bild, Name, Stufe, kleinem VERKAUFEN-Knopf und X; Werte in 2 Spalten mit dünnen Balken (Schaden, Tempo, Reichweite, Ziele, Besiegt bzw. Geerntet), eine Zeile Beschreibung, darunter die Ausbau-Knöpfe (Name + Preis in einer Zeile). Es bleibt offen, bis man X drückt, woanders hintippt oder verkauft. Auf schmalen Handys (< 520 px) liegt es über die ganze Breite oben oder unten, sonst an der Seite gegenüber der Truppe.
15. **Schöner und lebendiger (v0.12, Sandras Wunsch „mehr Animation“):** siehe „Animationen“ unten.
17. **Stamm-Hauptmenü wie BTD 6 (v0.14, Sandras Wunsch):** animierte Szene (wie Startbildschirm, hochkant unten mit Nachthimmel darüber), Logo „URZEIT-WACHT“, oben **Stammes-Level** mit EP-Balken, **Knochen** (Belohnungs-Währung, noch ohne Nutzen – gedacht zum Freischalten neuer Truppen), Ton-Knopf; links große Knöpfe **TRUPPEN** (die 5 Truppen + ihre Stufe-5-Formen), **ERFOLGE** (14 Erfolge mit Fortschrittsbalken, Zähler am Knopf), **REKORDE** (Medaille und bestes Ergebnis je Map, Statistik, „Fortschritt löschen“ mit Nachfrage); unten rechts großer grüner **SPIELEN**-Knopf. Gespeichert wird auf dem Gerät (localStorage `uw_save`). Map-Karten zeigen „REKORD: …“. Medaillen: Bronze = geschafft, Silber = ≥ 10 Leben, Gold = 20 Leben, Lila = Legendär.
    Pro Spiel (gewonnen, verloren oder über MENÜ verlassen): EP = besiegte Dinos + 5 × Runde + 100 bei Sieg (+200 Legendär), Knochen = Runde + 25 bei Sieg (+50 Legendär); steht auch auf dem Ende-Bildschirm. Level: Stufe 1→2 braucht 200 EP, danach je Stufe 100 mehr.
    Erfolge: Erster Sieg, je Welt ein Sieg-Erfolg (Dünen-Meister, Oasen-Hüter, Waldläufer, Vulkan-Bezwinger, Eiszeit-Held), Legendär, Ohne Kratzer (20 Leben), Dino-Jäger (100), Dino-Schreck (1000), Bossbrecher (5 Bosse), Goldgräber (10.000 Gold), Zukunft! (Stufe 5), Großer Hof (5 Bauern). Freigeschaltete Erfolge erscheinen im Spiel kurz als „ERFOLG!“.
18. **16 neue Truppen (v0.15, Sandras Auswahl aus 20 Entwürfen; abgelehnt: Netzwerfer, Mammut-Reiter, Mauerbauer, Funkenschläger).** Freischalten im Hauptmenü unter TRUPPEN mit **Knochen** (Startgeschenk 100 Knochen); danach in der Truppen-Leiste. Jede hat 5 Stufen mit 2 Pfaden und das futuristische Aussehen (Gerät ab Stufe 4 aus Metall mit Neon).

    | Truppe | Gold | Knochen | Fähigkeit | Pfad A / Pfad B |
    | --- | --- | --- | --- | --- |
    | Schleuderer | 55 | 30 | schnell, 1 Schaden, trifft Flieger | Doppelschleuder (mehrere Ziele) / Bleikugel (Schaden) |
    | Höhlenmaler | 60 | 30 | +50 % Gold von Dinos in Reichweite | Goldbilder (bis +150 %) / Kriegsbemalung (Truppen in der Nähe bis +50 % Schaden) |
    | Späherin | 75 | 40 | sehr große Reichweite, Flieger zuerst | Fernsicht (bis 8 Felder) / Adlerauge (doppelt gegen Flieger) |
    | Fallenstellerin | 70 | 40 | legt bis 3 Knochenfallen auf den Weg (3 Schaden) | Stachelfallen (bis 16) / Viele Fallen (bis 8 Fallen) |
    | Speerwerferin | 80 | 50 | Speer trifft 2 Dinos hintereinander | Speer-Hagel (Tempo) / Wurfmeisterin (Schaden) |
    | Fackelträgerin | 85 | 50 | Feuer + Brand 1/s für 3 s | Flammenmeer (Brand im Umkreis) / Glutfeuer (Brand bis 9/s) |
    | Pilzsammlerin | 80 | 60 | Giftwolke: +25 % Schaden, Gift 0,5/s | Giftnebel (bis +75 %) / Sporenwolke (Gift bis 5/s) |
    | Bumerangwerfer | 85 | 60 | trifft alles auf Hin- und Rückweg | Doppelbumerang / Klingenbumerang |
    | Harpunenfischer | 100 | 70 | 4 Schaden, doppelt auf Maps mit Wasser (Oase, Gletscher) | Schnellharpune / Walfänger (doppelt gegen Bosse) |
    | Bienenhüterin | 90 | 70 | Bienen stechen alle im Umkreis | Großer Schwarm (Schaden) / Killerbienen (Umkreis + bremst) |
    | Trommler | 90 | 80 | Truppen in Reichweite +20 % Tempo | Kriegstrommel (bis +60 %) / Donnertrommel (Reichweite) |
    | Schamanin | 100 | 90 | bremst Dinos auf 70 % (Bosse weniger) | Frostzauber (bis 40 %) / Fluchzauber (Dinos nehmen mehr Schaden) |
    | Falknerin | 120 | 90 | Adler, 3 Schaden, Flieger zuerst | Adlerschwarm (mehrere) / Riesenadler (Schaden) |
    | Kräuterfrau | 120 | 100 | heilt das Dorf um 1 Leben pro Runde | Heilkunde (bis 5) / Kräutergeld (bis +50 Gold pro Runde) |
    | Bärenkrieger | 130 | 100 | Keule 4 Schaden, betäubt 0,5 s, steht am Weg | Bärenstärke (Schaden) / Erdbeben (betäubt mehrere) |
    | Säbelzahn-Bändiger | 140 | 120 | Säbelzahnkatze springt Dinos an (3 Schaden) | Rudel (mehrere) / Säbelzahn-König (Schaden, doppelt gegen Bosse) |
19. **v0.16 (Sandras Wünsche):**
    - **Figuren größer nur in den Anzeigen** (Truppen-Leiste, Info-Fenster, Hauptmenü, Ziehen), **nicht auf dem Spielfeld**. Die Bilder werden knapp um die Figur zugeschnitten (`iconFor`). Auf dem Spielfeld gibt es dafür den Schalter `SC` (zurzeit 1 = Originalgröße; 1,5 hatte Sandra ausprobiert und abgelehnt).
    - **Truppen unterscheidbarer:** neue Truppen mit Körperformen (`NBODIES`: kräftig, schlank, Gewand, plus Umhang), eigenen Hauttönen; Kopfschmuck bleibt ab Stufe 4 (als Metall); auf Stufe 3–5 behält die Kleidung einen Farbton der eigenen Grundfarbe (`mixC`), auch bei den alten Truppen.
    - **Schwerer, Ausbau schwer zu bekommen:** Ausbau-Preise ×1,6 (`UPG_MUL`), Gold pro Dino ×0,7 (`GOLD_MUL`), Rundenbonus 5 + 2 × Runde (vorher 10 + 3 × Runde), Flieger Argentavis/Quetzalcoatlus Grundleben 5, T-Rex Dorf-Schaden 14. Neue `wv`: Welt 1 10 / Welt 2 13 / Welt 3 42 (Boss-Faktor 2,2) / Welt 4 14 / Welt 5 26.
      Bot-Ergebnis (nur die 5 Grundtruppen): Welt 1 gewonnen mit 14 Leben, Welt 2 verliert erst am Boss (Runde 30, Argentavis-Runden sind die Gefahr), Welt 3 gewonnen mit 6, Welt 4 verliert um Runde 18 (Flugsaurier – Luft-Truppen nötig), Welt 5 verliert am Frostzahn-Rex.
    - Spielschleife abgesichert: Ein Fehler in einem einzelnen Bild hält das Spiel nicht mehr an (`loop`/`step`, Warnung „Bildfehler“ in der Konsole).
20. **100 neue Dinos (v0.17, Sandras Wunsch „mehr Abwechslung, mehr Schwierigkeit“):** 80 Boden + 20 Flieger, alles echte Urzeit-Tiere (keine Film-Figuren), je Welt 16 + 4. Einfache Designs aus 18 Grundformen (`ARCH`: kleine Räuber, Kamm-Räuber, Strauß-Dinos, Hypsilophodon-Form, Dickkopf, Entenschnabel klein/mit Kamm, Hornsaurier, Panzersaurier, Stachelsaurier, Segelechse, Großräuber, Krokodil, Langhals, Hochhals, Titan, Urvogel, Flugsaurier) mit eigener Farbe (HSL), Muster (Streifen/Flecken) und Merkmal (Kamm, Horn, Rückenzacken, Segel). Werte je Grundform (`ASTAT`: Leben, Tempo, Gold, Dorf-Schaden, Abstand, Panzer); Hornsaurier, Panzersaurier und Stachelsaurier sind gepanzert.
    Liste (`XD`): Welt 1 Velociraptor, Oviraptor, Protoceratops, Psittacosaurus, Coelophysis, Eoraptor, Herrerasaurus, Pinacosaurus, Leptoceratops, Struthiomimus, Ornithomimus, Mononykus, Troodon, Avimimus, Microraptor, Segnosaurus + Flieger Pteranodon, Dimorphodon, Rhamphorhynchus, Archaeopteryx · Welt 2 Baryonyx, Suchomimus, Sarcosuchus, Ouranosaurus, Lambeosaurus, Corythosaurus, Edmontosaurus, Maiasaura, Styracosaurus, Chasmosaurus, Centrosaurus, Pachyrhinosaurus, Kentrosaurus, Dacentrurus, Hypsilophodon, Tenontosaurus + Pterodactylus, Tapejara, Anhanguera, Pelagornis · Welt 3 Diplodocus, Apatosaurus, Camarasaurus, Mamenchisaurus, Sauroposeidon, Patagotitan, Dreadnoughtus, Supersaurus, Stegosaurus, Euoplocephalus, Nodosaurus, Edmontonia, Sauropelta, Gastonia, Shunosaurus, Amargasaurus + Dsungaripterus, Thalassodromeus, Hatzegopteryx, Nyctosaurus · Welt 4 Tarbosaurus, Albertosaurus, Daspletosaurus, Gorgosaurus, Acrocanthosaurus, Carcharodontosaurus, Mapusaurus, Torvosaurus, Megalosaurus, Concavenator, Deinocheirus, Sinoceratops, Pentaceratops, Kosmoceratops, Saurolophus, Zuniceratops + Tupuxuara, Caiuajara, Cearadactylus, Pterodaustro · Welt 5 Cryolophosaurus, Nanuqsaurus, Ugrunaaluk, Leaellynasaura, Antarctopelta, Abelisaurus, Rajasaurus, Aucasaurus, Skorpiovenator, Ekrixinatosaurus, Guanlong, Monolophosaurus, Sinraptor, Yangchuanosaurus, Pachycephalosaurus, Stygimoloch + Alanqa, Arambourgiania, Zhejiangopterus, Pterorhynchus.
    **Rotation:** `M.extra` (neue Arten der Welt, nach Leben sortiert); `makeRound` mischt ab Runde 2 eine, ab Runde 6 zwei passend starke neue Arten zu den bekannten; neue Flieger erst ab Runde 8. Gesamtstärke ×1,1 (`XDIFF`). Neue `wv`: Welt 2 28 / Welt 4 26 / Welt 5 20 (Welt 1 und 3 unverändert). Bot: Welt 1 gewonnen 11 Leben, Welt 2 11, Welt 3 4, Welt 4 5, Welt 5 verliert (Runde 15–30, schwankt).
21. **Spezialfähigkeiten für 30 der neuen Dinos (v0.18, Sandras Wunsch „heilen und so“)** – `ABIL` (Dino → Fähigkeit), `ABN` (Name + Farbe des Zeichens über dem Dino). Beim ersten Auftreten je Spiel kurze Ansage (z. B. „HEILT! Maiasaura“).

    | Fähigkeit | Wirkung | Dinos |
    | --- | --- | --- |
    | Heilt | heilt andere Dinos in 30 px um 4 % alle 1,5 s (nicht andere Heiler; Bosse 1 %) | Maiasaura, Diplodocus, Ugrunaaluk |
    | Regeneriert | heilt sich selbst 3 %/s (nicht während er brennt) | Baryonyx, Carcharodontosaurus, Skorpiovenator |
    | Dicke Haut | nimmt 30 % weniger Schaden | Pinacosaurus, Sarcosuchus, Euoplocephalus, Deinocheirus |
    | Schild | Schild mit 40 % der Leben schluckt Schaden zuerst (blauer Ring) | Stegosaurus, Kosmoceratops |
    | Sprint | alle 4 s 1 s lang 2,2-fach schnell | Velociraptor, Daspletosaurus |
    | Brüllt | alle 5 s: Dinos in 42 px 3 s lang +30 % Tempo | Corythosaurus, Amargasaurus, Acrocanthosaurus, Cryolophosaurus |
    | Tarnung | etwa ⅓ der Zeit unsichtbar (halb durchsichtig), dann nicht angreifbar | Troodon, Microraptor, Nanuqsaurus |
    | Brut | beim Tod schlüpfen 2 Jungtiere (halbe Leben) | Oviraptor |
    | Unaufhaltsam | lässt sich nicht bremsen/betäuben, +15 % Tempo | Styracosaurus, Rajasaurus |
    | Stampft | alle 6 s: Truppen in 38 px 1,5 s betäubt (greifen nicht an) | Dreadnoughtus, Patagotitan, Pachycephalosaurus |
    | Sturzflug | Flieger tauchen alle 5 s für 1,2 s weg (nicht treffbar) | Pteranodon, Tapejara, Tupuxuara |
    Neue `wv` dazu: Welt 1 8, Welt 5 15 (Rest wie v0.17). Bot: Welt 1 gewonnen 10, Welt 2 10, Welt 3 6, Welt 4 7, Welt 5 verliert am Frostzahn-Rex (mit Stärke 13 hatte er sogar die geheime Runde erreicht).
22. **v0.19 (Sandras Wünsche):**
    - **Anzeige verdeckt die Karte nie:** MENÜ, Ton, Gold, Map/Runde, Boss-Leiste und Tempo sitzen in einer **festen Leiste oben** (`#hud`, Höhe `--hudh`: quer 50 px, hochkant 96 px in 2 Zeilen). Die Karte (`#stage`) beginnt darunter; `calcSize`/`fit` rechnen mit der Höhe unter der Leiste (`hudH()`). Truppen-Leiste und Info-Fenster beginnen ebenfalls unter der Leiste. (Der runde Truppen-Knopf und das Info-Fenster liegen weiter über der Karte.)
    - **Tempo-Regler:** Knopf „TEMPO x1 / x2“ rechts in der Leiste (`SPEED`); bei x2 wird `update()` pro Bild zweimal ausgeführt.
    - **Große Boss-Leiste** in der Anzeige-Leiste, solange ein Boss lebt: „BOSS: NAME“, Lebensbalken, „Leben / Maximum“ (`updBoss`, `#bossbar`). Hochkant ersetzt sie den Map-Namen. Der kleine Balken über dem Boss entfällt.
    - **Bosse sichtbar größer:** 1,6-fach gezeichnet (`BOSS_SC`), Trefferhöhe und Trefferzone wachsen mit (`d.bs`).
23. **Hauptmenü v0.20 (Sandras Wünsche: schöner & lebendiger, Dorf-Ausbau, besser auf dem Handy, alle Knöpfe nebeneinander):**
    - **Knöpfe nebeneinander** in einer Leiste unten (`#hnav` → `#hside` + `#hplay`): TRUPPEN, DORF, ERFOLGE, REKORDE. Quer: SPIELEN rechts daneben; hochkant: SPIELEN breit über der Knopf-Reihe. Logo mit Untertitel „STEINZEIT GEGEN DINOS“ wippt leicht.
    - **Eigene Szene** statt der Startbildschirm-Szene (`hubLayout`, `hubBuild`, `renderHubScene`, Zustand `HS`): die Leinwand `#hcv` passt ihr Seitenverhältnis dem Bildschirm an (quer 200 px breit, hochkant 120 px), damit hochkant nichts leer bleibt. Abendhimmel mit funkelnden Sternen, Mond, Sternschnuppen, Vulkan mit Rauch, Brachiosaurus-Schatten in der Ferne, Flugsaurier-Schatten, Lagerfeuer mit Funken, Glühwürmchen. Grok läuft zwischen Höhle und Feuer, Bogenschütze auf dem Hochstand schießt anlaufende Dinos ab, Schwertkämpfer hält Wache, Bauer am Kornspeicher.
    - **Dorf-Ausbau** (Knopf DORF, `VUP`, `SV.vil`, je 5 Stufen, bezahlt mit Knochen): Vorratslager +20 Startgold/Stufe (40/70/110/160/220), Palisade +2 Dorf-Leben/Stufe (50/90/140/200/270), Werkstatt Truppen −4 %/Stufe (60/100/150/210/280), Schmiede Ausbau −4 %/Stufe (wie Werkstatt), Kornspeicher Bauern +10 % Ernte/Stufe (wie Lager). Wirkung im Spiel über `VILB()`, `applyVil()` (beim Map-Start: `VHP`, `UNITS[k].cost` aus `cost0`), `nextUpg` (Rabatt auf `nextUpg0`), `farmG(u)`. Die Gebäude stehen sichtbar im Dorf der Szene (`VB`-Zeichnungen, ab Stufe 3/4 größer, Stufe 5 mit goldener Fahne; ab 10 Ausbaustufen ein zweites Zelt). Grünes „!“ am DORF-Knopf, wenn genug Knochen für einen Ausbau da sind.
    - `VHP` ist jetzt variabel (20 + Palisade). Gold-Medaille und Erfolg „Ohne Kratzer“ = Sieg mit vollen Dorf-Leben (`best.f`, alte Spielstände: 20 Leben).
24. **Helden (v0.21, Sandras Vorgaben):** Im Hauptmenü unter **HELDEN** einen Helden wählen (nur einer pro Map), neue mit **Knochen** freischalten. Jeder Held kämpft selbst, stärkt Truppen (Aura), hat eine **Spezial-Fähigkeit** (Knopf unten links im Spiel mit Ladekreis, Stufe und EP-Balken; PC: Taste E/Q) und steigt **im Spiel über Kills** von Stufe 1 bis 10 auf (nicht kaufbar; 1 EP je besiegtem Dino, 2 bei eigenem Kill, +30 bei Boss; Schwellen `XPT`). Aussehen wechselt mit der Stufe wie bei den Truppen: 1–3 Steinzeit, 4–6 Metall, 7–9 Hightech, 10 Zukunft (`heroEra`, `HDEF`, `heroSpr`). Alle Helden sind rot umrandet und laufen per Tippen.

    | Held | Knochen | Kampf | Aura | Fähigkeit (Nachladen) |
    | --- | --- | --- | --- | --- |
    | Grok, der Häuptling | frei | Keule, ab Stufe 6 zwei Dinos | Truppen in 44 px bis +20 % Tempo | Kriegsschrei: alle Truppen 8–13 s +30 % Tempo, Dinos in der Nähe kurz betäubt (60 s) |
    | Kira, die Schützin | 150 | Bogen → Pistole (St. 4, sehr schnell) → Scharfschützengewehr (St. 7, riesige Reichweite, durchschlägt Panzer) → Plasma-Gewehr (St. 10, 2 Ziele); trifft Flieger | Dinos in ihrer Reichweite nehmen bis +15 % Schaden | Meisterschuss: 3 Schüsse auf die stärksten Dinos, je 20 × Stufe (40 s) |
    | Bruk, der Bärenkämpfer (Sandra: „muss sich sehr abheben“) | 200 | riesig im Bärenfell mit Bärenkopf und Pranken, trifft 2–4 Dinos; Bärenfell wird ab Hightech zur Mech-Rüstung | Truppen in 44 px bis +25 % Schaden | Bärenzorn: Erdstoß betäubt Dinos in 60 px (2 s, Bosse 0,7 s) + 10 × Stufe Schaden, dann 10 s Raserei (2× Schaden, 2,5× Tempo) (45 s) |
    | Lira, die Sängerin | 300 | Schallwellen treffen alle Dinos um sie (auch Flieger); kann überall hin (auch Wasser/Lava) | ALLE Truppen auf der Karte bis +15 % Tempo | Kampflied: 50 s lang alle Truppen +50 % Schaden (Sandras Vorgabe), lädt 176–140 s |

    Code: `HEROES`, `HERO_ORDER`, `heroStats(typ,stufe)`, `heroReset()` (bei Map-Start), `heroXP()`, `heroAbility()`, `heroTick(dt)` (Aura über `u.buf`/`u.dbuf`, Kira über `weakT/weakV`), `drawHero0`, `updHeroBtn`, Knopf `#hbtn`. Speicher: `SV.heroes`, `SV.hero`. Die Hauptmenü-Szene zeigt den gewählten Helden.
    Nebenbei behoben: seltener Zeichenfehler im Startbildschirm („drawImage not of type“) – negativer Bildzähler bei großen Zeitwerten (`%2` → `&1`).
25. **v0.22 (Sandras Wünsche):**
    - **Knochen-Anzeige** jetzt auch auf dem Startbildschirm (oben links, „100 KNOCHEN“) und in der Map-Auswahl (oben rechts); im Hauptmenü mit Wort „KNOCHEN“. Alle Anzeigen haben die Klasse `bonesn` und werden über `updBones()` (bei jedem `show()`) aktualisiert. Achtung: Die Klasse `bn` gehört der Boss-Leiste.
    - **10 neue Maps, je 2 pro Schwierigkeit** (jetzt 15 Maps). Neue Map-Felder: `w` = Schwierigkeit/Dino-Welt 0–4 (bestimmt Dinos, Boss, Startgold `START_GOLD[M.w]`, Jungtiere `BABY[M.w]`, neue Arten `extra`) und `pal` = eigene Bodenfarben (`TH`: meadow, canyon, savanna, swamp, pinewood, ash, tundra); `theme` bleibt das Grund-Thema (Bodenmuster, Teilchen, Musik, Ladebildschirm). Die alten 5 Maps behalten Index 0–4 (Speicherstand, Erfolge, geheime Runde nur in Map-Index 4).

      | Schwierigkeit | Neue Maps (Index) | Wege |
      | --- | --- | --- |
      | Leicht | Grüne Wiese (5), Rote Schlucht (6) | je 1 Eingang |
      | Mittel | Savannen-Tümpel (7, Wasserloch), Flussufer (8, Teich) | je 1 Eingang |
      | Schwer | Nebelsumpf (9), Tannenhain (10) | je 2 Eingänge |
      | Sehr schwer | Aschefeld (11, Vulkan oben rechts), Feuerschlucht (12, Vulkan unten links) | 1 / 2 Eingänge |
      | Extrem | Frosttundra (13, gefrorener See), Eispass (14, Dorf links) | je 2 Eingänge |
    - **Map-Auswahl nach Schwierigkeit gruppiert** mit Überschriften (Sterne + LEICHT … EXTREM), 3 Karten je Reihe am PC, neue Maps mit „NEU“. Map-Nummern folgen der Anzeige-Reihenfolge (`mapNo(i)`, auch im Spiel, Ladebildschirm und bei REKORDE).
    - Bot-Ergebnis (Held Grok): Leicht 20/20 Leben, Mittel 12/13, Schwer 6/6, Sehr schwer 8/8, Extrem: Tundra verlor am Boss (danach Stärke 15 → 14), Eispass 3 Leben.
26. **v0.23 (Sandras Wünsche):**
    - **Held platzieren statt steuern:** Eintrag „HELD“ ganz oben in der Leiste (`data-k="hero"`, `bName/bCost/bIcon`), ziehen oder antippen + Karte antippen; `hero.placed`, Einfallen mit Staub (`hero.drop`). Vorher kämpft er nicht, sammelt keine EP, Fähigkeits-Knopf versteckt. Antippen des Helden öffnet das Info-Fenster mit Stufe, EP, Werten und Fähigkeits-Knopf (kein Verkaufen). Tippen auf freie Karte bewegt nichts mehr (`moveTo`/WASD entfernt).
    - **Truppen nach Preis sortiert** (`avail()`; gleicher Preis → Knochen-Preis), auch im Hauptmenü unter TRUPPEN.
    - **Truppen-Leiste größer:** immer 2 Spalten, große Bilder (Handy 80 px, quer 68 px, PC 96 px), scrollbar (`touch-action:pan-y` – senkrecht wischen scrollt, zur Seite ziehen platziert).
    - **Die 10 neuen Maps komplett neu**, damit keine Map einer anderen gleicht: eigene Bodenmuster (`PATS[pal]`), eigene Deko (`D.flower, baobab, grass, mesa, bigshroom, shroomsmall, shell, driftwood, obsrock, stalag, glowcrystal, mammoth`), eigene Wegformen, eigener Ladebildschirm (`LSCENE[pal]`).

      | Stufe | Map (Index) | Besonderheit | wv[0] |
      | --- | --- | --- | --- |
      | Leicht | Blumenwiese (5) | Spirale, Dorf in der Mitte | 8 |
      | Leicht | Strandbucht (6) | Meer unten, schräger Zickzack | 8 |
      | Mittel | Savanne (7) | großes W aus Schrägen, Baobabs | 20 |
      | Mittel | Rote Felsenstufen (8) | Treppe, rote Gesteinsschichten, Tafelberge | 13 |
      | Schwer | Pilzwald (9) | 2 Eingänge, Wege kreuzen sich (X), Riesenpilze, dunkel | 24 |
      | Schwer | Moor (10) | Eingänge oben + unten, trüber Tümpel (`wcol`, `noGrass`) | 28 |
      | Sehr schwer | Aschewüste (11) | Blitz-Zickzack, graue Asche, Dampfquellen | 26 |
      | Sehr schwer | Lavafall (12) | Vulkan oben Mitte, Lava senkrecht, 2 Brücken, Obsidian | 22 |
      | Extrem | Frosttundra (13) | Eingänge links + rechts, Dorf unten Mitte, Mammutknochen | 10 |
      | Extrem | Eishöhle (14) | dunkle Kristallhöhle, leuchtende Risse | 8 |
      Bot (ohne Held): Leicht 20/20, Savanne 9, Felsen ≈ 4–10, Pilzwald 4, Moor ≈ 2–6, Aschewüste 8, Lavafall 8, Tundra 1, Eishöhle verliert am Boss (wie der Gletscher).
    - **Gesamt-Check:** veraltete Texte korrigiert (Tipps, Flieger-Hinweis „nur Bogenschützen“, Start-Hinweis), lange Einleitungen in den Menü-Fenstern gekürzt, Knochen im Fenster-Kopf, Rekord-Text kürzer, Sterne im Spiel nach Schwierigkeit (vorher falsch bei neuen Maps).
    - **5 Verbesserungen:** Design: (1) Menü – Medaille auf jeder geschafften Map-Karte + „GESCHAFFT x/15“ mit Balken in der Map-Auswahl, (2) Menü – Glanz-Animation über PLAY/SPIELEN, wackelnde Symbole, Karten in Fenstern gleiten nacheinander herein, (3) Spiel – **Vorschau der nächsten Runde** in jeder Pause (Dino-Bilder, „FLIEGER“, Boss rot leuchtend; `#nextr`, `updNext`). Spiel: (4) **LOS!-Knopf** in der Pause startet die Runde sofort, Bonus = 3 Gold je übrige Sekunde, (5) **Zielwahl** je Truppe im Info-Fenster: ERSTER / STÄRKSTER / LETZTER (`u.tm`, `TM`, `TMS` in `frontDino(s)`; nicht bei Bauer, Kräuterfrau, Trommler, Maler, Fallen, Reiter, Schamanin, Pilze, Bienen).
27. **Profile + Online-Speicher (v0.24, Sandras Wunsch):** Vor dem Hauptmenü kommt das **Anmeldefenster** (`#login`): Tab NEUES PROFIL (Name 3–12 Zeichen, **4-stellige PIN**, eins von **22 Profilbildern**) und Tab ANMELDEN (Name + PIN); darüber die Profile „AUF DIESEM GERÄT“ zum direkten Weiterspielen. Der alte Spielstand (`uw_save`) wird ins erste Profil übernommen.
    - Lokal: `uw_profiles` = {active, list:{name_key:{name,pin,av,online}}}, Spielstand je Profil unter `uw_save:<name_key>` (`saveKey()`, `normSave()`); `SV.t` = Zeitpunkt des Stands (wird in `save()` gesetzt).
    - Online (**Supabase**): `CLOUD={url,key}` oben im Profil-Teil von `index.html` – leer = nur lokal. Aufrufe nur über die RPC-Funktionen `uw_register`, `uw_login`, `uw_save` aus `supabase-setup.sql` (Tabelle `uw_players` von außen gesperrt, PIN mit bcrypt, nach 5 falschen PINs 15 Min. Sperre, jeder Name nur einmal, ein älterer Stand überschreibt nie einen neueren). Lokal getestet mit Postgres 16.
    - Abgleich: `save()` → nach 4 s `pushCloud()`; beim Betreten des Hauptmenüs `pullCloud()` (neuerer Online-Stand wird übernommen, sonst hochgeladen); beim Verlassen der Seite sofort (`keepalive`). Nie mitten im Spiel übernommen. Bei gleichzeitigem Spielen auf zwei Geräten gewinnt der zuletzt gespeicherte Stand.
    - Hauptmenü oben links: Profilbild, Name, Punkt für den Speicherstatus (grün online, gelb speichert, rot Fehler, grau nur Gerät), Stammes-Level. Antippen → Fenster PROFIL (Bild ändern, ONLINE SICHERN für reine Geräte-Profile, PROFIL WECHSELN, NEUES PROFIL, VON DIESEM GERÄT ENTFERNEN).
    - Profilbilder `AVS` (4 Helden, 8 Truppen, 10 Dinos), Farben `AVBG`, `avatarURL(i)`.
    - **Eingerichtet (17.12.2026):** Sandras bestehendes Supabase-Projekt „Dino data“ (kostenloses Konto erlaubt nur 2 Projekte), URL `https://cyeyuhpymdfgkcwgzrhd.supabase.co`, publishable key steht in `CLOUD`. `supabase-setup.sql` ist dort ausgeführt; geprüft: `uw_login` antwortet, Tabelle `uw_players` und `uw_check` sind von außen gesperrt (401), das Spiel erreicht den Speicher aus dem Browser. Den geheimen Schlüssel (`sb_secret_…`/service_role) niemals in die Seite. Die PIN liegt auf dem Gerät im Klartext (für automatisches Speichern) – für ein Kinderspiel vertretbar. Kostenlose Supabase-Projekte pausieren nach etwa 1 Woche ohne Nutzung (im Dashboard „Restore“).
28. **Handy-Version (v0.25, Sandras Feedback „Map viel zu klein, Menü bleibt beim Scrollen nicht offen“):**
    - **Karte größer, aber immer ganz sichtbar:** Die Spielfläche wird so groß wie möglich gezeichnet, ohne dass etwas abgeschnitten wird. Hochkant (Breite ≤ 700 px) ist die Anzeige-Leiste nur noch **einzeilig 48 px** (ohne Map-Namen, Boss-Leiste ohne Zahl). **Quer auf dem Handy** (Höhe ≤ 500 px) liegt die Anzeige als **schmale Spalte links** (`--hudw` 92 px, `hudSide()`, `hudW()`), die Karte bekommt die volle Höhe. Ergebnis iPhone 13: Feld hochkant 23,7 → 25,7 px, quer 20,9 → 24,5 px. Die Regeln stehen im letzten `<style>`-Block vor `<script>` (sonst überschreiben ältere Regeln sie).
    - **Truppen-Leiste:** zu Beginn **zu**; öffnet/schließt nur über den runden Knopf (`barWanted`, `setPanel`, `syncBar()`). Beim Antippen oder Ziehen einer Truppe/des Helden und bei offenem Info-Fenster ist sie kurz weg und kommt danach **von selbst wieder**. Seit v0.27 schließt Tippen **neben** die offene Leiste sie wieder (siehe 30). **Senkrecht wischen scrollt** die Leiste (startet keinen Zug und wählt nichts aus), nur seitliches Ziehen nimmt eine Truppe mit.
29. **Epische Boss-Leiste (v0.26, Sandras Wunsch „oben über der Karte, so episch wie möglich“):** Die Boss-Leiste sitzt nicht mehr in der Anzeige-Leiste, sondern schwebt **oben mittig über der Karte** (`#bossx`, `updBoss()`): Bild des Bosses im glühenden Rahmen, Name in Feuerschrift zwischen zwei Pixel-Totenköpfen, Schild „WELTBOSS“ (Nachtstachel: „GEHEIMER BOSS“), dicker Lebensbalken mit Glanzlicht, 10er-Unterteilung, heller Schadensspur (zieht verzögert nach) und „Leben / Maximum“. Fliegt beim Auftritt mit Aufblitzen herein, glüht pulsierend, Glutfunken steigen auf, blitzt bei jedem Treffer. Ab 50 % „WÜTEND!“ (schnelleres Glühen), ab 25 % „LETZTE KRAFT!“ (Leiste zittert), beim Sieg „BESIEGT!“ und ausblenden. Bei „Bewegung reduzieren“ ohne Animation. Die alte `#bossbar` gibt es nicht mehr.
30. **v0.27 (Sandras Wünsche):**
    - **AUTO-Knopf** in der Anzeige (quer unter RUNDE, hochkant neben TEMPO; `AUTO`, gespeichert als `uw_auto`, Standard AUS). **AUS:** Nach jeder Runde wartet das Spiel, bis man **LOS!** drückt (Vorschau der nächsten Runde bleibt stehen, kein Bonus). **AN:** Die nächste Runde startet nach 4 s von selbst; LOS! startet sofort mit Bonus (3 Gold je übrige Sekunde). Logik in `spawnTick` (`AUTO||wave.t<=0`).
    - **Leiste schließt beim Tippen daneben:** Ist die Truppen-Leiste offen, schließt jedes Tippen außerhalb von Leiste und rundem Knopf sie (Listener auf `pointerdown` in der Capture-Phase); ein Tipp auf die Karte macht dann sonst nichts. Platzieren funktioniert wie vorher (Leiste ist dabei ja ausgeblendet).
    - **Sieg-Bildschirm „DU HAST ES GESCHAFFT!“** mit Hinweis und Knopf **UNENDLICH WEITER** (auch nach Legendär/entkommen). **Unendlich-Modus** (`endless`): Runden gehen über 30 hinaus („RUNDE 37 · ENDLOS“), Zusammensetzung wie Runde 29, Stärke wächst weiter mit `budget(n)` × 1,045^(n−30), bis 40 Dinos je Runde, jede 10. Runde ein Boss mit Begleitern. Am Ende (Dorf fällt oder MENÜ): `recordEndless()` – 3 Knochen + 15 EP je geschaffter Zusatzrunde, Bestwert `best[map].e` (bei REKORDE und auf der Map-Karte als „Endlos R…“). Stärke (Wald): R29 2084 · R31 2420 · R35 3499 · R40 (Boss) 6802 · R50 15148 · R60 31669.
31. **Balance + Effekte (v0.28, Sandras Wünsche „zu schnell Gold, Bauern overpowered, zu schnell Stufe 5“):**
    - Gold pro Dino ×0,66 (vorher 0,7), Rundenbonus 5 + 1,9 × Runde. **Bauer** 80 Gold, alle 7 s 8 Gold (Ausbau: 11 / Großbauer 15·22·35 / Schnellernte 5,5 s · 4,5 s+12 · 3,5 s+14).
    - Ausbau teurer je Stufe (`TIER_MUL`: Stufe 3 ×1,1, 4 ×1,3, 5 ×1,8) – dafür **stärker** (`buffUpg`: Stufe 2 +10 %, 3 +15 %, 4 +30 %, 5 +50 % auf Schaden, Brand, Betäubung, Schwächung, Tempo, Bremsen, Trommel; Gold-Werte nicht).
    - **Pro Truppenart nur eine Stufe 5 je Pfad** (`t5Taken`; Info-Fenster zeigt „STUFE 5 SCHON VERGEBEN“). Gibt es eine Stufe 5, machen die übrigen Truppen dieser Art **5 % weniger** Schaden bzw. Ernte (`t5Malus`, Hinweis im Info-Fenster).
    - Dinos gesamt etwas schwächer (`XDIFF` 0,95), `wv` Wasserstelle 22, Wald 33, Savanne 17, Felsenstufen 11, Pilzwald 21, Moor 24. Bot (ohne Held): Welt 1 gewonnen 14, Welt 2/3 verlieren erst ganz am Ende, Welt 4 gewonnen 5, Welt 5 gewonnen.
    - **Sichtbare Zustände** an den Dinos (`drawStatus`): der Dino wird in seiner Form eingefärbt + Teilchen + kleines Symbol über dem Kopf – Brand (orange, Flammen), Langsam (blau, Frost), Betäubt (Sterne), Gift (grün, Bläschen; Pilzsammlerin), Fluch (lila; Schamanin), Kiras Zielmarkierung (rotes Fadenkreuz).
32. **Dritter Pfad C (v0.29, Sandras Wunsch „wie bei BTD 6 mit 3 Pfaden, drittes Design, Fähigkeiten skill-based“):** Jede der 21 Truppen hat jetzt Pfad **A (orange)**, **B (blau)** und **C (grün)**. Stufe 2 ist gemeinsam, ab Stufe 3 wählt man einen der drei Pfade (kein Crosspathing wie bei BTD 6, siehe Bericht). Pfad C (`PC3`, erzeugt aus den Grundwerten): Stufe 3 stärker + mehr Reichweite, **Stufe 4 bringt eine Fähigkeit, die man selbst auslöst**, Stufe 5 macht beides stärker. Preise wie Pfad A. Aussehen: eigene grüne Kleidung/Neon (`PCLOTH.c`, `NEON.c`, `PCOL.c`).
    - Fähigkeiten (`useAbility`, Nachladen `ABCD`): Salve (`volley`, 6 s dreifach schnell: Bogen, Schleuder, Bumerang), Explosion (`nova`: Steinwerfer, Schwert, Fallen, Fackel, Pilze, Bienen, Säbelzahn), Volltreffer (`snipe`, stärkster Dino: Späherin, Speer, Harpune, Falknerin), Beben (`quake`, betäubt: Reiter, Bärenkrieger), Kriegsruf (`rally`, alle Truppen +50 % Tempo: Maler, Trommler), Eiszeit (`freeze`, alle Dinos gebremst: Schamanin), Erntefest (`harvest`, 70/140 Gold: Bauer), Heiltrank (`heal`, 3/6 Leben: Kräuterfrau).
    - Auslösen: runde Knöpfe links über dem Helden-Knopf (`#abar`, Ladekreis lila, leuchtet wenn bereit) oder im Info-Fenster.
    - **Ausbau-Fenster neu:** drei Spalten nebeneinander (Pfadname, Stufen-Balken, nächster Ausbau mit Preis bzw. GESPERRT / MAX / STUFE 5 SCHON VERGEBEN), darunter der Fähigkeits-Knopf.
33. **Multiplayer (v0.30, Sandras Wunsch „bis zu 4 Personen, Lobby-Codes wie bei BTD 6, ohne extra Tools“):** Im Hauptmenü ist SPIELEN geteilt: **SPIELEN** (allein) und **ONLINE** (lila). ONLINE → Bildschirm `#lobby`: **LOBBY ERSTELLEN** (5-stelliger Code, `netCode`) oder **Code eingeben + BEITRETEN**. Die Lobby zeigt bis zu 4 Spieler mit Profilbild und Farbe (rot/blau/grün/gelb), der Gastgeber wählt die Map und drückt START. Läuft über **Supabase Realtime** (Broadcast + Presence, Kanal `uw-lobby-<CODE>`) im selben Projekt wie der Online-Speicher – keine Tabelle, kein Server nötig; `supabase-js` wird erst beim Öffnen von ONLINE von cdn.jsdelivr.net geladen (`loadSB`).
    - **Gastgeber rechnet** (Dinos, Runden, Treffer, Gold), schickt **5× pro Sekunde** den Stand (`netSnap`: Gold, Leben, Runde, Dinos mit Wegstrecke, Truppen mit Stufe/Pfad/Besitzer, Held). **Mitspieler** spielen dieselbe Map, rechnen zwischendurch selbst weiter (Pfeile fliegen, Dinos laufen) und übernehmen den Stand (`netApply`, Dinos sterben nur beim Gastgeber). Ihre Aktionen (bauen, ausbauen, verkaufen, Ziel, Fähigkeit, LOS!) gehen als `act` an den Gastgeber (`netSend`/`netAct`).
    - **Gemeinsam:** Gold und Dorf-Leben gehören dem Team; jeder darf alle Truppen ausbauen/verkaufen; ein farbiger Strich unter der Truppe zeigt, wer sie gebaut hat (`ownerDot`). Nur der Gastgeber hat einen Helden sowie AUTO und TEMPO.
    - Positionen werden geräteunabhängig umgerechnet (`toC`/`fromC`, Wegversatz `POFF`), damit Handy hochkant und PC quer zusammen spielen können. Bäume/Steine stehen je Bildschirm etwas anders; der Gastgeber prüft Online-Bauplätze deshalb ohne Deko (`canPlace(...,true)`).
    - Ende: Sieg/Niederlage kommt vom Gastgeber (`over`), UNENDLICH WEITER und NOCHMAL nur beim Gastgeber (Mitspieler folgen). Verlässt der Gastgeber das Spiel/die Lobby, landen alle mit Hinweis im Hauptmenü. Wer später beitritt, steigt ins laufende Spiel ein. Mehr als 4 → „Lobby ist voll“.
    - Getestet mit 3 echten Verbindungen (PC-Gastgeber, Handy hochkant, PC): Lobby, Start, Bauen vom Handy, LOS! vom Mitspieler, Ausbau, Abgleich der Dinos (±2 px), Gastgeber verlässt.
    - Grenzen (kostenloses Supabase): etwa 2 Mio. Echtzeit-Nachrichten pro Monat – grob 50–70 Mehrspieler-Partien à 30 Minuten mit 4 Spielern.
34. **Feinschliff (v0.31):**
    - **EINSTELLUNGEN** (Zahnrad oben rechts im Hauptmenü, `SET`, gespeichert als `uw_set`, `setHTML`/`bindSet`): Musik- und Effekt-Lautstärke (Schieberegler), Ton-Modus, Tempo x2 als Standard, Runden automatisch starten, Goldzahlen, Effekt-Symbole über Dinos, Bildschirm wackeln, viele/wenige Wetter-Teilchen, Vibration (Android, bei Dorf-Treffern und Bossen; `vib()`).
    - **Musik:** Lieder sind doppelt so lang (8 Takte, neue Takte `b3`), leiser Akkord-Teppich zu jedem Takt, zweite Stimme (Terz) in der zweiten Hälfte, Trommelwirbel am Ende jedes Abschnitts, Bass folgt den Akkorden.
    - **Neue Klänge:** `ability` (Fähigkeit), `blast` (Explosion/Beben), `freeze` (Eiszeit).
    - **Animation:** Beim Bauen breitet sich ein Ring mit Funken aus; Mond im Hauptmenü hochkant tiefer (überdeckt den Untertitel nicht mehr).
35. **Multiplayer-Ausbau (v0.32, Sandras Wünsche):**
    - **Map-Auswahl in der Lobby:** Der Gastgeber sieht alle 15 Maps als Raster mit Vorschaubild, Nummer, Namen und Sternen (`#lbmaps`, Knöpfe `data-m`). Alle sehen die gewählte Map groß mit Schwierigkeit (`#lbsel`); die Wahl wird sofort an alle geschickt (Ereignis `map`), auch an später Beitretende.
    - **Team-Stärke:** Die Zeile `#lbteam` zeigt z. B. „TEAM: 3 SPIELER · Dinos +50 % · Gold −10 %“. Pro zusätzlichem Spieler werden die Wellen **25 % stärker** (`teamMul()` in `budget`) und alle Gold-Einnahmen **5 % kleiner** (`goldK()`: Dinos, Rundenbonus, LOS-Bonus, Bauer, Kräuterfrau). Die Spielerzahl wird beim START festgelegt (`NET.teamN`) und gilt bis zum Ende. Allein (und offline) bleibt alles wie vorher.
    - **Eigene Kasse je Spieler:** Ab 2 Spielern hat jeder ein eigenes Gold (Start: 60 % des Startgolds pro Person). Gold für Dinos und Rundenbonus wird gleichmäßig auf alle verteilt (`teamGold`), Bauern und Kräuterfrauen zahlen an den, der sie gebaut hat (`earnTo(u.owner,…)`). Der Gastgeber führt die Kassen (`NET.W`) und schickt sie im Stand mit (`wg`); Aktionen eines Spielers bezahlt dieser aus seiner Kasse (`asPlayer`). Dorf-Leben bleiben gemeinsam.
    - **Gold teilen:** Knopf **TEILEN** in der Anzeige-Leiste (nur online, `#shareb`) öffnet das Fenster `#share`: alle Mitspieler mit Profilbild, Farbe und aktuellem Gold, je Knöpfe **+25 / +100 / HÄLFTE** (Aktion `give` → `netGive`). Der Beschenkte sieht kurz „Mia schenkt dir 25 Gold!“ (Ereignis `gift`).
    - Getestet mit 3 echten Verbindungen (PC-Gastgeber, Handy hochkant, PC): Map-Wahl kommt bei allen an, Team-Werte ×1,5 / ×0,9, Startgold je 150 (Wald), Geschenk Handy → Gastgeber und Gastgeber → Handy (Hälfte) richtig verbucht, Bauen/Ausbau/LOS!/Verlassen wie vorher.
36. **v0.33 (Sandras Wünsche):**
    - **Spielstand speichern (nur allein, nicht online):** Ein laufendes Spiel wird je Map gemerkt (`SV.runs[map]`, wird mit dem Profil auch online gesichert). Gespeichert wird **an den Rundengrenzen** (`runKeep`: vor jeder Runde in `startRound`, nach jeder Runde in `endRound`) und beim Verlassen über MENÜ oder beim Schließen/Wechseln der App (`visibilitychange`/`pagehide` → `runOnHide`, sofort online hochladen). Zwischen den Runden wird der aktuelle Stand gespeichert, mitten in einer Runde der Stand vom Rundenbeginn (die Runde wird wiederholt). Gemerkt werden Runde, Gold, Leben, besiegte Dinos, Endlos-Modus, Held (Art, Platz, Stufe, EP) und alle Truppen (Art, Platz geräteunabhängig über `toC`/`fromC`, Stufe, Pfad, Ausgaben, Kills, Zielwahl) – `runSnap()`/`applyRun()`; Ausbauten werden beim Laden über `nextUpg0` nachgebaut.
      **Verloren → Spielstand gelöscht** (`runDrop` in `loseGame`), ebenso nach einem Sieg (wer UNENDLICH WEITER spielt, bekommt ab der nächsten Runde wieder einen Spielstand).
      Weiterspielen: Map-Karten zeigen „WEITER · R12“; Antippen öffnet das Fenster „SPIELSTAND GEFUNDEN“ (`#resume`) mit WEITERSPIELEN / NEU STARTEN / ZURÜCK. (Der WEITER-Knopf im Hauptmenü aus v0.33 ist seit v0.34 wieder weg – Sandras Wunsch: Weiterspielen nur über die Map-Karte.)
      EP/Knochen: Beim Verlassen über MENÜ gibt es die Belohnung wie bisher sofort; beim Weiterspielen zählen danach nur neue Runden/Dinos (`PAID`, `runPaid`).
    - **QUESTS** (neuer Knopf im Hauptmenü zwischen ERFOLGE und REKORDE, grünes Zahl-Abzeichen = abholbereit): **50 Aufgaben** (`QST`: id, Name, Text, Wert, Ziel, Knochen), Belohnung zusammen 2.750 Knochen (10–250 je Quest). Fertige Quests stehen oben mit grünem **ABHOLEN**, abgeholte grau unten (`SV.q`). Im Spiel kurze Meldung „QUEST ERFÜLLT!“ (`checkQuests`). Themen: Dinos besiegen (50–5.000), Bosse (1–25), Flieger, gepanzerte Dinos, Truppen platzieren, Ausbauten, Stufe 5, Truppen-Fähigkeiten, Helden-Fähigkeit, Held Stufe 10, Runden überstehen, Gold verdienen, Bauern-Ernte, Spiele/Siege, je Schwierigkeit ein Sieg, 5/15 Maps gewonnen, 3 Goldmedaillen, Endlos Runde 40, LOS!, Dorf-Ausbau, Truppen/Helden freischalten, Online-Spiel.
      Neue Zähler in `SV.st`: `fly, arm, placed, upg, ab, hab, rounds, harv, los, online` (`stI()`; Aktionen anderer Spieler zählen beim Gastgeber nicht mit, `NET.remote`).
    - **Truppen 5 % teurer** (Gold im Spiel): `cost0 = round(Grundpreis × 1,05)`, der Werkstatt-Rabatt rundet jetzt auf ganze Gold statt auf 5. Beispiele: Bogenschütze 63, Bauer 84, Schwertkämpfer 74, Steinwerfer 95, Dino-Reiter 126, Säbelzahn-Bändiger 147. Ausbau-Preise unverändert.
37. **v0.34 (Sandras Wünsche):**
    - **Truppen-Ränge** im Hauptmenü unter TRUPPEN: jede freigeschaltete Truppe hat Rang 0–5 (`SV.tr`), gekauft mit Knochen (`RCOST` 15/30/50/80/120, zusammen 295 je Truppe), gilt dauerhaft in jedem Spiel. Pro Rang **+8 % Schaden, +5 % Tempo, +3 % Reichweite** (Bauer: +6 % Ernte, +5 % Tempo). Code: `RK(typ)`, `rankRange(u,werte)` (nach `makeUnit` und jedem `Object.assign` eines Ausbaus), Schaden/Tempo über `u.dbuf`/`u.buf` in der Truppen-Schleife, Ernte in `farmG`. Anzeige: Rang-Balken, Bonus-Text, grüner Knopf „RANG n · x KNOCHEN“ (`.rup`).
    - **Sehr schwer und Extrem viel härter:** `WHARD=[1,1,1,1.35,1.8]` multipliziert die Rundenstärke in `budget()` je Schwierigkeit. In der Map-Auswahl steht bei diesen Gruppen „Truppen-Ränge nötig: im Menü unter TRUPPEN“.
      Bot (nur die 5 Starttruppen, ohne Held): **Rang 0 verliert auf allen 6 Maps** (Vulkan R19, Aschewüste R19, Lavafall R30, Gletscher R10, Tundra R13, Eishöhle R13); **Rang 5 gewinnt alle** mit 5–8 Leben (Gletscher sogar bis in die geheime Runde).
    - **WEITER-Knopf im Hauptmenü entfernt** – Weiterspielen über die zuletzt gespielte Map-Karte („WEITER · R…“ → Fenster mit WEITERSPIELEN / NEU STARTEN).
38. **11 neue Truppen (v0.35, Sandras Auswahl aus 15 Vorschlägen; abgelehnt: Felsroller, Teerwerfer, Holzfäller, Tierflüsterin).** Jetzt 32 Truppen (5 Start + 27 freischaltbar). Alle mit 3 Pfaden (C mit Fähigkeit), eigenem Aussehen (`NT`, ab Stufe 4 Metall/Neon), Rängen und Info-Werten. Gold = Grundpreis × 1,05.

    | Truppe (key) | Gold | Knochen | Fähigkeit | Pfad A / B / C (Fähigkeit) |
    | --- | --- | --- | --- | --- |
    | Blasrohr-Jägerin (`blow`) | 65 | 50 | Giftpfeile, Gift stapelt sich (0,5/s je Pfeil, bis 3-fach, 4 s), trifft Flieger | Giftmischerin (bis 2/s, 8-fach) / Schnellfeuer (bis 3 Dinos) / Giftschützin (Salve) |
    | Töpferin (`pot`) | 80 | 50 | Tonkrug zerspringt in 4 Splitter auf Dinos im Umkreis | Splitterkrug (bis 12 Splitter) / Schwerer Krug (bis 6 Schaden je Splitter) / Brennmeisterin (Explosion) |
    | Knochenschnitzer (`bone`) | 85 | 60 | Truppen in Reichweite durchschlagen Panzer (`pierceA`) | Knochenspitzen (+10–30 % Schaden) / Knochenspeere (wirft selbst, bis 8) / Ahnenschnitzer (Kriegsruf) |
    | Eiswerferin (`ice`) | 95 | 70 | friert getroffenen Dino 1 s ein (Bosse ¼), danach kurz langsam | Tiefkühlung (bis 3,2 s) / Eissplitter (friert alle im Einschlag) / Frostmeisterin (Eiszeit) |
    | Muschelhorn-Bläserin (`horn`) | 95 | 80 | alle 6 s: Dinos in Reichweite 20 px zurück (Bosse ¼, Unaufhaltsame nicht) | Sturmhorn (bis 60 px) / Schnelles Horn (bis alle 2,5 s) / Donnerhorn (Beben) |
    | Sterndeuterin (`seer`) | 90 | 80 | macht getarnte Dinos sichtbar; Truppen in Reichweite 10 % Volltreffer (doppelter Schaden, `critA`) | Glücksstern (bis 45 %) / Himmelsauge (riesige Reichweite) / Orakel (Kriegsruf) |
    | Tauschhändler (`trade`) | 100 | 90 | Zinsen nach jeder Runde: 5 % des Golds, max. 25 | Zinsen (bis 12 %, max. 120) / Handelsweg (+35 Gold/Runde) / Großhändler (Erntefest) |
    | Wolfshüter (`wolf`) | 110 | 90 | Wölfe jagen Dinos im Umkreis von 72 px ums **Dorf** (letzte Verteidigung, `guard`) | Wolfsrudel (bis 4 Dinos) / Alpha-Wolf (bis 20, doppelt gegen Bosse) / Rudelmutter (Salve) |
    | Bernsteinsammlerin (`amber`) | 110 | 100 | schließt Dino 3 s in Bernstein ein + nimmt 25 % mehr Schaden (Bosse nur gebremst) | Dicker Bernstein (bis 6,5 s) / Bernsteinregen (bis 4 Dinos) / Harzmeisterin (Eiszeit) |
    | Wettermacher (`storm`) | 130 | 110 | alle 3 s ein Blitz auf einen zufälligen Dino **irgendwo auf der Karte** | Kettenblitz (bis 5 Blitze) / Donnerkeil (bis 25 + betäubt) / Sturmrufer (Volltreffer) |
    | Sternenrufer (`star`) | 150 | 130 | alle 20 s ein riesiger Meteor (25 Schaden, Radius 26) | Großer Meteor (bis 100, Radius 40) / Meteorschauer (bis alle 7 s) / Sternenhüter (Volltreffer) |

    Code: Werte in `UNITS`/`UPG`/`PC3`, Verhalten in `newUnitTick` (seer, bone, storm, wolf, horn, trade) bzw. über `shoot` mit neuen Geschossen `dart`, `ice`, `pot`, `amber`, `meteor` (Treffer in `kindHit`, Zeichnung in `render`). Gift-Stapel `d.pk/pkT/pkD`, Bernstein `d.ambT` (orange Einfärbung), Blitz `bolt()`, Wolf-Bild `WOLFS`, Zinsen in `endRound`. Fähigkeits-Grundschaden ist jetzt bei 12 gedeckelt (sonst wäre der Meteor-Volltreffer 3.600). Quest „Voller Stamm“ verlangt jetzt alle 27 (150 Knochen).
    Test (jede Truppe auf 5a/5b/5c gegen 10 zähe Dinos, 8 s): alle Pfade wirken, keine Fehler.
39. **v0.36 (Sandras letzte Wünsche):**
    - **Grüner Pfad C überarbeitet:** Werte wachsen jetzt passend zur Truppe (`PC3`-Funktion `o()`): Bauer mehr Ernte **und** schneller (keine Reichweite), Kräuterfrau Heilung 3/4/5, Maler mehr Gold-Bonus, Pilzsammlerin/Bernstein schwächen stärker, Fallenstellerin mehr Fallen, Wolfshüter größerer Schutzkreis, Knochenschnitzer stärkt Truppen (+9/18/33 %), Tauschhändler mehr Zinsen usw. Die Texte der Stufen werden aus den Werten erzeugt, die sich wirklich ändern (`CTXT`, `cDesc`) – z. B. „mehr Ernte, schneller“ statt „mehr Reichweite“.
    - **Eigenes Lied für jede der 15 Maps** (`SONGS.map0` … `map14`, `mapSong()`): eigene Tonleiter (z. B. Blumenwiese Dur, Pilzwald Ganzton, Moor Lokrisch, Lavafall Blues, Eishöhle In-Skala), eigenes Tempo (80–140), eigene Trommeln und Melodie-Klang (Rechteck/Dreieck/Sinus). Boss-Musik bleibt.
    - **2 neue, sehr starke Helden** (`HEROES`, `HDEF`, `heroStats`):

      | Held | Knochen | Kampf | Aura | Fähigkeit |
      | --- | --- | --- | --- | --- |
      | Rexa, die Dino-Bändigerin | 500 | Peitsche trifft 2–4 Dinos, Raptor beißt den ersten zusätzlich (1,5×) | Truppen in 60 px bis +24 % Schaden, +12 % Tempo | **Ruf der Urzeit** (50 s): ein T-Rex stürmt alle Wege rückwärts und trifft jeden Bodendino (40 × Stufe, betäubt) – `rexRuns`, `rexTick`, `drawRex` |
      | Vulkar, der Feuerrufer | 600 | Feuerbälle mit Fläche + Brand, trifft Flieger, Reichweite 70–88 | alle Dinos in Reichweite brennen (bis 1,65/s) | **Vulkanausbruch** (70 s): 10 + Stufe Meteore auf zufällige Dinos der Karte, je 12 × Stufe (`hero.erupt`) |
      Test Stufe 10 gegen 10 zähe Dinos (8 s): Grok 130, Bruk 428, Rexa 685, Vulkar 684 Schaden; Fähigkeit: Bruk 1.396, Vulkar 3.503, Rexa 9.252.
    - **Großer Fehler-Check:** Zufalls-Bot auf allen 15 Maps je 30 Runden mit allen 32 Truppen (zufällig platzieren, ausbauen auf a/b/c, Fähigkeiten, verkaufen), allen 6 Helden und Rängen – keine Fehler, keine ungültigen Werte (NaN), keine hängenden Runden. Info-Fenster jeder Truppe auf jeder Stufe/jedem Pfad ohne „undefined/NaN“, alle Menü-Fenster geprüft, Spielstand mit neuen Truppen + Rexa gespeichert und geladen, Mehrspieler mit echten Verbindungen, alle alten Tests grün. Behoben: „→“ wird in der Pixelschrift nicht angezeigt (Kira-Text, Ausbau-Fenster, Home-Bildschirm-Hinweis).
40. **v0.37:** **Endlos-Modus zeigte nach jeder Runde einen Sieg** („LEGENDÄR!“), weil `endRound` „Runde > 30 → Sieg“ prüfte. Jetzt endet eine Endlos-Runde nur mit „RUNDE n GESCHAFFT“; Banner beim Rundenstart zeigt „RUNDE n“ statt „???“; nach einem Endlos-Boss kehrt die Map-Musik zurück. Getestet: Dünental R31–42 und Gletscher (nach Legendär) R32–43 ohne Sieg-Bildschirm. App-Icon-Links haben eine Versionsnummer (`?v=36`), damit Handys kein altes Bild nehmen; das Icon gibt es nur über die Pages-Adresse, nicht über den Claude-Link.
41. **v0.38 (Sandra: „viel schwerer“, Bauern zu stark; Balance testet ab jetzt sie):**
    - **Alle Dinos +53 % Leben:** `XDIFF` 0,95 → 1,45 (gilt für alle Maps, Bosse, Endlos; Sehr schwer/Extrem zusätzlich `WHARD`).
    - **Bauer schwächer (≈ −45 % Gold pro Sekunde):** Grundwert alle 8 s 5 Gold (vorher 7 s / 8). Stufe 2 7 Gold (11) · Großbauer 9 / 13 / 20 (15 / 22 / 35) · Schnellernte 6,5 s / 5,5 s + 8 / 4,5 s + 9 (5,5 / 4,5 + 12 / 3,5 + 14). Pfad C wächst automatisch mit.
    - Nicht selbst auf Balance getestet (Sandras Regel 0) – nur Funktionstest.
42. **v0.39 (Sandra: „grüner Pfad für jeden viel zu overpowered“):** Pfad C abgeschwächt, nicht selbst auf Balance getestet (Regel 0).
    - Werte-Zuwachs Stufe 3/4/5: ×1,15 / ×1,3 / ×1,5 (vorher ×1,3 / ×1,6 / ×2,1), Reichweite ×1,06 / ×1,1 / ×1,15 (vorher ×1,12 / ×1,15 / ×1,22) – jetzt wie Pfad A/B.
    - Preise Pfad C ×1,25 gegenüber Pfad A.
    - Fähigkeiten: Nachladen ×1,5 (`ABCD` 45–90 s); Salve 5 s doppelt (vorher 6 s dreifach); Explosion 6×/10× Grundschaden (12×/22×); Volltreffer 15×/30× (35×/70×); Beben betäubt 1/1,5 s, Bosse 0,3/0,5 s, 3× Schaden (2/3 s, 0,7/1,2 s, 5×); Kriegsruf +30 % für 6/8 s (+50 %, 8/10 s); Eiszeit auf 60 %/50 % für 4/5 s, Bosse 80 % (35 %/25 %, 6/8 s, Bosse 60 %); Erntefest 40/80 Gold (70/140); Heiltrank 2/4 Leben (3/6).
43. **v0.40 Name ändern (Sandras Wunsch):** Im Profil-Fenster Bereich **NAME ÄNDERN** (Eingabefeld `#pfnm`, Knopf `#pfnmok`, Meldung `#pfnmmsg`). Regeln wie beim Anlegen (`NAME_RX`, 3–12 Zeichen); Name schon auf dem Gerät → Hinweis. `renameLocal(alt,neu,name)` verschiebt den Spielstand auf den neuen Schlüssel `uw_save:<name>` und benennt in `uw_profiles` um. Online-Profile rufen zuerst `uw_rename(p_name,p_pin,p_new)` auf (prüft PIN über `uw_check`, Name frei?, ändert `name_key` + `name`; Spielstand/PIN/Bild bleiben). Fehlt die Funktion in Supabase (HTTP 404), zeigt das Spiel „Online-Umbenennen ist noch nicht eingerichtet“. SQL in `supabase-rename.sql` – **Sandra muss es einmal im Supabase-SQL-Editor ausführen.** Lokal mit Postgres 16 getestet (falsche PIN, vergeben, zu kurz, nur Schreibweise, Umbenennen + Login mit neuem Namen, Tabelle bleibt gesperrt).
44. **v0.41 Level-System (Sandras Vorgaben, Teil 1 des großen Umbaus):**
    - **Kurve:** Stufe 2 braucht 3000 EP, jede weitere 500 mehr (`lvlOf`). EP pro Spiel unverändert (Dinos + 5 × Runde + 100 Sieg …), gutgeschrieben über `addXP()`.
    - **Level-Wand:** Startcharaktere = die 5 Grundtruppen + Grok. Truppen ab Stammes-Level (`LVREQ`): 2 Schleuderer, Maler · 3 Späherin, Fallen · 5 Speer, Fackel, Blasrohr, Töpferin · 8 Pilze, Bumerang, Knochenschnitzer · 10 Harpune, Bienen, Eis · 13 Trommler, Horn, Sterndeuterin · 16 Schamanin, Falknerin, Händler, Wolfshüter · 20 Kräuterfrau, Bär, Bernstein · 24 Säbelzahn, Wettermacher · 28 Sternenrufer. Helden (`HLVREQ`): Kira 4, Bruk 8, Lira 12, Rexa 18, Vulkar 25. Gekauft wird weiter mit Knochen; gesperrt steht „GESPERRT · AB STAMMES-LEVEL n“. **Schon gekaufte Truppen/Helden bleiben** (Sandra).
    - **Umstellung für alle Spieler** (einmalig in `normSave`, Merker `SV.mig=41`, auch für Online-Stände): altes Level nach alter Kurve (`oldLvlOf`), EP auf 0 (Level 1), **(altes Level − 1) × 100 Knochen**; Fenster „NEUES LEVEL-SYSTEM“ (`SV.migInfo`).
    - **Level-Belohnungen:** je Aufstieg 40 + 10 × Level Knochen, alle 5 Level +200 (`lvlReward`); Fenster „LEVEL AUF!“ mit allem, was jetzt kaufbar ist (`SV.lvUp`, `openPanel('lvup')`); Ende-Bildschirm zeigt „LEVEL AUF!“.
    - `SV.lvl` wird mitgespeichert (für `supabase-players.sql`).
45. **v0.42 Schwierigkeit je Map (Teil 2):** Antippen einer Map-Karte öffnet immer das Fenster `#resume` (`pickMap`): Map-Name, ggf. „SPIELSTAND GEFUNDEN“ mit WEITERSPIELEN, darunter **LEICHT** (Gegner −10 %), **MITTEL** (normal), **SCHWER** (Gegner +20 %) mit „GESCHAFFT“ je Stufe; neues Spiel ersetzt einen Spielstand. Code: `DIFF` (0/1/2), `DNAME`, `DMUL=[.9,1,1.2]` in `budget()` (gilt für alle Dinos und Bosse), `loadMap(i,res,df)`, Spielstand merkt `df`, Anzeige „MAP 7 · Wald · SCHWER“. Siege je Stufe als Bitmaske `best[map].dw` (1 Leicht, 2 Mittel, 4 Schwer); alte Siege zählen als Mittel (`normSave`). Online vorerst immer Mittel (`NET.df`, kommt mit Teil 4).
46. **v0.43 Versionen und automatische Updates (Sandras Wunsch):** `VER` + `NEWS` in `index.html`: beim ersten Öffnen einer neuen Version im Hauptmenü Fenster „NEUE VERSION x! – Das Update hat geklappt!“ mit Stichpunkten (`openPanel('news')`, gemerkt in localStorage `uw_ver`; danach ggf. das Level-Fenster). `checkUpdate()` holt alle 3 Minuten und beim Zurückkehren in die App `version.json` (ohne Cache); ist die Nummer höher, lädt `tryUpdate()` neu (`?v=<neu>` umgeht den 10-Minuten-Zwischenspeicher von GitHub Pages) – sofort im Menü/Map-Auswahl, im laufenden Match erst danach (Hinweis „Neue Version … wird nach dem Spiel geladen“), nie in der Online-Lobby oder einem Online-Spiel. Der Spielstand wird vorher gesichert. Wirkt bei allen, die v0.43 einmal geladen haben; ältere offene Versionen kann man nicht von außen neu laden.
47. **v0.44 Rahmen + getrennter Multiplayer-Fortschritt (Teil 3 + 4):**
    - **Rahmen je Map-Karte** statt der alten Medaillen: Bronze = Leicht geschafft, Silber = Mittel, Gold = Schwer (höchste geschaffte Stufe zählt). Sind **alle Maps einer Sterne-Gruppe auf allen drei Stufen** geschafft (`dw===7`), werden ihre Rahmen **rot** (pulsierend) und die Gruppen-Überschrift zeigt „SEQUENZ ABGESCHLOSSEN“. Code: `BEST(mp)`, `frameOf(i,mp)` (0–4), `seqDone(w,mp)`, Klassen `.fr0`–`.fr4` (CSS-`outline`). Karten-Text: „Geschafft: LEICHT, MITTEL“ bzw. „Bis Runde n“ (`recText(i,mp)`). `medalOf(i)` = Rahmen im Einzelspieler (Quest „Goldrahmen“: 3 Maps auf Schwer).
    - **Multiplayer getrennt:** Online-Spiele schreiben in `SV.mp.best` (`recordGame`/`recordEndless` über `BEST(NET.inGame)`), Einzelspiele in `SV.best`. REKORDE zeigt beide Listen. In der Lobby tragen die Map-Knöpfe die eigenen Multiplayer-Rahmen, die gewählte Map zeigt „Dein Multiplayer-Stand“.
    - **Schwierigkeit in der Lobby:** Gastgeber wählt LEICHT/MITTEL/SCHWER (`#lbdiff`, `NET.df`), wird mit `map`/`start` an alle geschickt, auch an später Beitretende und bei NOCHMAL.
    - Getestet mit 3 echten Verbindungen: Wahl kommt an, Spiel läuft bei allen auf SCHWER, Sieg zählt nur im Multiplayer-Fortschritt.
48. **v0.45 Ein Held pro Spieler online (Teil 5, Sandras Regel):** Jeder Spieler nimmt online genau einen Helden mit (gleiche Helden erlaubt), **Rexa und Vulkar je nur einmal pro Lobby**.
    - Lobby: Bereich **DEIN HELD** (`#lbhero`, eigene freigeschaltete Helden; Rexa/Vulkar „VERGEBEN“, wenn ein früher Gekommener sie hat). Der Held steht in der Presence (`netTrack()`, Feld `hero`), Spielerkarten zeigen ihn. Doppelte starke Helden: Karte rot „REXA DOPPELT“, START gesperrt („REXA / VULKAR NUR EINMAL“) bis getauscht (`heroClash()`).
    - Spiel: `hero` ist jetzt `let`; `HMAIN` = eigener Held, `XH` = Helden der anderen (owner → Held), `withHero(h,fn)` rechnet/zeichnet mit dem jeweiligen Helden, `allHeroes()`. Der Gastgeber rechnet alle Helden (Angriff, Aura, EP pro Kill für jeden, Fähigkeiten). Mitspieler setzen ihren Helden über die Leiste (Aktion `hplace`, Gastgeber prüft Platz + Rexa/Vulkar-Regel, sonst Meldung `hfail` „Held: …“), Fähigkeit über Aktion `hab`. Stand: `H`-Liste im Snapshot. Farbiger Strich unter jedem Helden zeigt den Besitzer (`heroDot`). T-Rex-Sturm wird einmal gezeichnet (`drawRex` in der Zeichenliste).
    - Getestet mit 3 echten Verbindungen: Konflikt erkannt, START gesperrt, Tausch → START frei; alle drei Helden stehen bei allen, sammeln EP; Kira-Fähigkeit vom Handy wird beim Gastgeber ausgelöst; Ablehnung „Zu nah am Helden“ kommt beim Spieler an.
49. **v0.46 Endlos-Modus als eigener Spielmodus (Teil 6):** SPIELEN öffnet **SPIELMODUS** (`#modepick`): **LEVEL-MODUS** (wie bisher) oder **ENDLOS-MODUS** (`EMODE`, `setMode`). Map-Auswahl zeigt „Endlos-Modus · Map wählen“; das Map-Fenster bietet nur die Schwierigkeit (kein Spielstand) und zeigt „BESTE: RUNDE n“ je Stufe.
    - Ab Runde 1 endlos (`endless=true` beim Start), Wellen wachsen weiter (`budget`), **kein großer Boss**; **alle 5 Runden ein Mini-Boss** (Boss der Welt, 1,25-fach gezeichnet, Leiste „MINI-BOSS“): Leben = 25 % der Rundenstärke × (1 + 10 % je bisherigem Mini-Boss) – wird also immer stärker (Test: R5 11 → R30 207 Leben).
    - **Knochen nur für Mini-Bosse:** je +5 (`miniBones`, sofort gutgeschrieben, online per Ereignis `mb` an alle), keine Knochen für Wellen/Ende; EP wie gewohnt. Bestwert je Map und Schwierigkeit `best[map].em=[L,M,S]` (online in `SV.mp`), Ende-Text „Endlos-Modus: Runde n erreicht · k Mini-Bosse · +5k Knochen“. Kein Spielstand-Speichern im Endlos-Modus.
    - **Online:** Gastgeber wählt in der Lobby MODUS (`#lbmode`, `NET.em`), wird mit `map`/`start` verschickt.
    - Getestet: Modus-Auswahl, 31 Runden ohne Sieg, 6 Mini-Bosse = 30 Knochen, Rekord gespeichert; online sieht der Mitspieler den Modus und bekommt für den Mini-Boss ebenfalls 5 Knochen.
50. **v0.47 Langzeit-Motivation (Sandras Auswahl 1, 2, 3, 4, 5, 8 + Freunde):** Neue Knöpfe rechts im Hauptmenü (`#hext`): TÄGLICH, SAISON, RANGLISTE, FREUNDE, SKINS.
    - **Herausforderungen** (`makeChal`, `CHAL`, `RULES`): täglich (Map aus Leicht–Sehr schwer, zufällige Schwierigkeit, 1 Regel, 40 Knochen + 5 je Serientag bis +30) und wöchentlich (ab Montag, beliebige Map, SCHWER, 2 Regeln, 150 Knochen); für alle gleich (Zufall aus dem Datum). Regeln: Nur Fernkämpfer, Schnelle Dinos (+30 %), Ohne Held, Knappe Kasse (½ Startgold), Kein Ackerbau, Zähe Dinos (+25 %). Serie `SV.dstreak/dbest`, Wochen gesamt `SV.wdone`. Kein Spielstand-Speichern, kein UNENDLICH WEITER.
    - **Zufällige Ereignisse** (`EVS`, `startEvent` ~22 % je Runde ab Runde 3, auch online vom Gastgeber): Meteoritenschauer, Nebel (Reichweite ×0,75 über `EVR` in `frontDinos`), Goldregen (doppeltes Gold), Erdbeben (Bodendinos alle 5 s betäubt), Sturm (Flieger gebremst).
    - **Saisons** (`seaId`, `addSP`): 4 Wochen ab 14.12.2026, 30 Stufen à 100 Punkte; Punkte je Spiel = Dinos/5 + 2 × Runde + 50 Sieg, Tages-Aufgabe +60, Wochen-Aufgabe +200. Jede Stufe (15 + 5 × Stufe) Knochen, jede 5. doppelt; Stufe 15 Flammenrahmen, 20 Schatten-Krieger, 30 Lava-Grok + Frost-Steinwerfer. `SV.sTop` = höchste je erreichte Stufe.
    - **Skins** (`SKINS`, Seltenheit `RAR` selten/episch/legendär): Farbe (Palette), leuchtender Umriss in Skin-Farbe, eigene Teilchen (`skinFx`: Glut, Schnee, Schatten, Sterne, Gold) und Geschossfarbe (`projNeon`). 7 Helden-Skins, 7 besondere Truppen-Skins, dazu für **jede** Truppe ein goldener Meister-Skin (2.500 Dinos). Bedingungen u. a. Saison-Stufe, 7-Tage-Serie, 4 Wochen-Aufgaben, Sequenzen, 10 Siege auf SCHWER, Stammes-Level 30, 50 Mini-Bosse, Endlos R75/R100, Ranglisten-Platz. **Profilrahmen** (`FRAMES`): Knochen (5.000 gesammelt), Flammen, Eis, Meister, Gold (alle Maps auf SCHWER), Champion (Platz 1). Ausrüsten in SKINS (`SV.skin`, `SV.hskin`, `SV.frame`); online sehen alle die Skins (Aktion/Snapshot tragen `sk`).
    - **Meisterschaft** (`SV.mast`, nur eigene Truppen): Abzeichen bei 100/500/1.000/2.500 besiegten Dinos (+20/50/100/250 Knochen, `checkSkins`), Anzeige im TRUPPEN-Fenster.
    - **Rangliste** (Endlos-Modus, nur Online-Profile): nach jedem Endlos-Spiel `uw_submit_score` (PIN-Prüfung, nur Verbesserungen zählen, Plausibilitäts-Prüfung) → Platz → `SV.lbBest`; Fenster RANGLISTE mit Map, Schwierigkeit, ALLEIN/ONLINE und Top 10 (`uw_top`).
    - **Freunde:** Jeder Spieler hat einen festen **Freundes-Code** (6 Zeichen, `SV.fc`, aus dem Profilnamen berechnet). Hinzufügen per Code (`uw_friend`, sonst über die Live-Anzeige). Live-Status über Supabase Realtime: eigener Kanal `uw-f-<CODE>` mit Presence (Name, Bild, „im Menü“ / „spielt Wald · SCHWER · Runde 12“ / „in einer Lobby“, offene Lobby), Freunde lauschen darauf (`frWatch`). **EINLADEN** öffnet bei Bedarf eine Lobby und schickt eine Einladung; der Freund bekommt das Fenster „… lädt dich ein – BEITRETEN“ (`#invite`). Ist ein Freund in einer offenen Lobby: **BEITRETEN**. Grünes Abzeichen = Freunde online.
    - **Sandra muss `supabase-v047.sql` einmal ausführen** (sonst: Rangliste zeigt „noch nicht eingerichtet“, Freunde nur findbar, wenn sie gerade online sind). Lokal mit Postgres 16 getestet; Freunde/Einladen mit echten Verbindungen getestet.
51. **v0.48 Neue Charaktere (Sandras Auswahl 1, 2, 3, 9, 10 und Held C).** Jetzt 37 Truppen (5 Start + 32 freischaltbar) und 7 Helden. Alle Truppen mit 3 Pfaden (C mit Fähigkeit), eigenem Aussehen (`NT`), Meister-Skin, Rängen, Info-Werten. Nicht selbst auf Balance getestet (Regel 0) – nur Funktionstest.

    | Truppe (key) | Gold | Knochen | Level | Fähigkeit | Pfad A / B / C (Fähigkeit) |
    | --- | --- | --- | --- | --- | --- |
    | Grubengräberin (`pit`) | 85 | 70 | 10 | gräbt bis 2 Gruben auf den Weg (alle 4 s); Bodendino steckt 1 s fest (Bosse 30 %), danach kurz langsam; jede Grube hält 4 Dinos | Fallgruben (länger fest + Pfähle 2/4/8 Schaden) / Viele Gruben (3/4/6 Gruben, schneller) / Erdmeisterin (Beben) |
    | Federtänzerin (`dance`) | 90 | 80 | 13 | Truppen in Reichweite +15 % Reichweite | Weiter Tanz (bis +35 %) / Kriegstanz (Truppen schneller) / Geistertänzerin (Kriegsruf) |
    | Sonnenspiegel-Weise (`mirror`) | 110 | 90 | 16 | Lichtstrahl auf einen Dino, wird mit der Zeit stärker (bis 4-fach), trifft Flieger | Brennglas (stärkerer Strahl) / Sonnenfeuer (bis 12-fach, lädt schneller) / Sonnenpriesterin (Volltreffer) |
    | Stammesälteste (`elder`) | 100 | 90 | 20 | Ausbau von Truppen in ihrer Reichweite −10 % | Weisheit (bis −30 %) / Stammesrat (−12 % + Truppen bis +30 % Schaden) / Stammesmutter (Erntefest) |
    | Knochen-Balliste (`ballista`) | 140 | 110 | 24 | Riesenbolzen (6 Schaden) fliegt durch alle Bodendinos in einer Linie bis zum Kartenrand, Reichweite 6 Felder | Schwere Bolzen (bis 30) / Schnellspanner (bis alle 1,6 s) / Belagerer (Salve) |

    **Held Tok, der Erfinder** (`tok`, 450 Knochen, ab Stammes-Level 22, Farbe blau): Schleuder (trifft Flieger), baut von selbst **Steintürme** neben sich (1 Turm, ab Stufe 3/6/9 bis 4; Abstand 12 s → 8,4 s), die mit 1–5,5 Schaden schleudern. Fähigkeit **Belagerungsmaschine** (60 s, Ansage „KATAPULT!“): 12 s lang alle 0,45 s ein Felsbrocken auf den stärksten Bodendino (8 × Stufe Schaden, Fläche 16 px), ein Katapult steht neben ihm. Türme blockieren Bauplätze („Hier steht ein Turm“); beim Drehen des Handys werden sie neu gebaut.
    Code: Gruben `pits` (Auslösen nach den Fallen, `d.pitT` gegen Mehrfach-Treffer), Bolzen `bolts`, Strahl `u.bt`/`u.bm` (Zeichnung in `render`), Reichweite-Aura über `u.range0` (in `rankRange`) × `u.rb`, Rabatt `elderDisc(u)` in `nextUpg`, Tok: `heroStats('tok')`, `HDEF.tok`, `tokSpot`, `TURRET`, `drawTurret`, `h.turrets`, `h.siege`, Geschoss-Art `rock`. Neue Werte in `buffUpg` (`bdps`) und Pfad C (`o()`: stuck, pitMax, bdps, rbuf, disc). `level-wand.png` neu.
52. **v0.49 Faire Abstimmung aller Truppen (Sandra hat den Stärketest ausdrücklich verlangt – Ausnahme von Regel 0, Regeln von ihr bestätigt):**
    - **Test-Regeln:** Jede Truppe allein, **gleiches Gold** (Stufe 1: 400 Gold → so viele wie bezahlbar; Pfade: 2.500 Gold → eine auf Stufe 5, Rest weitere bis Stufe 4), 3 Läufe auf **Dünental (LEICHT)** und **Wasserstelle (MITTEL)** (beide nur 1 Eingang), Endlos bis Runde 80, Pfad-C-Fähigkeit sofort bei Bereitschaft. **Flieger kosten im Test keine Leben** (sonst verlieren reine Boden-Truppen unabhängig von ihrem Schaden). Wertung: Runden, bis das Dorf fällt. **Band:** ±30 % um den Mittelwert aller Kämpfer (Stufe 1: 10,3 Runden, Stufe 5: 14,3) – darüber schwächer, darunter stärker, in Schritten von 15 %, höchstens 4 Schritte.
    - Unterstützer (Vergleich mit einem Bogenschützen zum gleichen Preis) waren zu ungenau (Zufall größer als Wirkung) → **nicht geändert**. Wirtschaft (Bauer, Händler) über Rückzahl-Zeit: nur Großbauer (Pfad A) −15 % Ernte. Unempfindlich auf Schaden und darum nicht geändert: Bärenkrieger B (Stärke kommt vom Betäuben), Fallenstellerin C, Sternenrufer C.
    - Umsetzung: `TUNE` (Faktor je Truppe: `0` = Grundwert für alle Stufen, `a/b/c` = Pfad) + `applyTune()` direkt nach `ABCD`: ändert die echten Werte in `UNITS`/`UPG` (Schaden: dmg, dps, pdps, bdps, burn) und die Texte „x Schaden“. **Kein Ausbau macht schwächer:** jede Stufe hat mindestens den Schaden pro Sekunde der vorigen (`prev`), deshalb wirkt eine Abschwächung bei Pfaden ohne eigenen Schaden (z. B. Balliste B, Sternenrufer B) vor allem auf Stufe 5.
    - Faktoren: Schleuderer 0,85 (B 0,72) · Speerwerferin 0,85 (B 0,72) · Harpune 0,72 (B 0,85) · Blasrohr 0,85 (C 1,52) · Eiswerferin 1,75 (A 1,75, B 0,85, C 1,75) · Spiegel 1,15 (B 1,75) · Bogen C 1,75 · Steinwerfer A 0,72 · Schwert A 0,52, B 0,61 · Reiter C 1,15 · Späherin C 1,52 · Fackel A 0,61, B 0,85, C 1,75 · Pilze B 0,52, C 1,75 · Bumerang A 0,61, B 0,52 · Bienen A 0,72, C 1,75 · Säbelzahn A 0,85 · Töpferin B 0,52 · Wetter A 0,72, C 0,61 · Sternenrufer A/B 0,52 · Balliste A/B 0,52, C 0,85 · Bauer A 0,85 (Ernte).
    - Nach 4 Schritten noch außerhalb des Bands (Sandra fragen): zu stark Schwert A, Pilze B, Bumerang B, Balliste A/B, Sternenrufer A/B, Bärenkrieger B; zu schwach Eiswerferin (alle), Bogen C, Bienen C, Spiegel B.
    - Testskripte (nicht im Repo): `fair.js` (Messung), `probe.js` (Art + Wirtschaft), `driver.py` (Ablauf), Ergebnisse `res_L1.json`/`res_L5.json`.
53. **v0.50 Stufe-1-Stärke nach Rollen + Owner-Konto (Sandras Wünsche):**
    - **Regel (Sandra):** Im Test ohne Ausbau (400 Gold, Dünental LEICHT + Wasserstelle MITTEL, 6 Läufe, Flieger kosten keine Leben) schafft **keine Truppe mehr als 7 Runden**, und Truppen mit Zusatznutzen sind schwächer als reine Kämpfer:
      **A – nur Schaden, nur Boden** (Ziel 6–7): Schwert, Speer, Harpune, Säbelzahn, Balliste, Reiter, Fallen · **B – Schaden + Extra** (Flieger, Fläche, Gift, Dorfschutz; Ziel 5–6): Bogen, Schleuder, Späherin, Falknerin, Bumerang, Bienen, Töpferin, Steinwerfer, Sternenrufer, Spiegel, Wolfshüter, Blasrohr · **C – Schaden + starke Wirkung** (friert, betäubt, Brand, schwächt, ganze Karte; Ziel 4–5): Eiswerferin, Bärenkrieger, Fackel, Pilze, Wettermacher. Ergebnis: A 6,5–7, B 5,3–6, C 4,5–5 Runden.
    - Umsetzung: neuer `TUNE`-Schlüssel **`1` = nur Stufe 1** (in `applyTune`): Schaden in `UNITS` wird verkleinert, der alte Wert wird in Stufe 2 (`UPG.l2`) fest eingetragen → **Ausbauten bleiben unverändert**, nur die unausgebaute Truppe ist schwächer (Faktoren 0,12 Wetter bis 0,8 Reiter). Auch der Text `info` („2 Schaden“) passt sich an. Unterstützer und Gold-Truppen unverändert (machen allein keinen Schaden).
    - **Owner-Konto:** Sandra hat online das Profil **„Owner“** angelegt (PIN kennt nur sie; steht NICHT im Code). Bestätigt der Server beim Abgleich (`pullCloud` → `uw_login` ok) den Namen „Owner“, ruft das Spiel `ownerGrant()` auf: Knochen immer wieder auf 999.999 aufgefüllt, alle Truppen + Helden, alle Ränge 5, Dorf 5, alle Skins + Rahmen, Stammes-Level 30. Ein reines Geräte-Profil „Owner“ ohne Server bekommt nichts (getestet). Maps/Rekorde/Quests werden nicht geschenkt.
54. **v0.51 Ausgebaute Truppen nach Rollen + Owner-Gold (Sandras Wünsche):**
    - Gleicher Test wie 52, aber 2.500 Gold (eine Truppe Stufe 5 auf dem Pfad, Rest weitere bis Stufe 4). Ziele je Gruppe (wie in 53, dazu Knochenschnitzer → A, Grubengräberin → C): **A 14–16, B 12–14, C 10–12 Runden** (vorher Mittelwert 13,7, Spanne 5–30). Ergebnis: **58 von 74 Pfaden in ihrer Gruppe.**
    - „Abgleich-System“: Faktor je Pfad (`TUNE[t].a/b/c`, Schaden) in Schritten (Verhältnis Ziel/Ergebnis, 0,55–1,5 je Schritt, 6 Runden). Reagiert ein Pfad kaum auf Schaden, wird zusätzlich die **Wirkung** geregelt: neuer Schlüssel `as/bs/cs` (Betäuben, Einfrieren, Bremsen, Schwächen, Festhalten, Zurückstoßen) – z. B. Bärenkrieger B Betäuben ×0,21.
    - **Nicht einstellbar** (zurück auf den Stand vor 54, Sandra fragen): Balliste A/B, Bumerang A, Sternenrufer A/B, Wettermacher A/C (zu stark: treffen viele Dinos/ganze Karte/durchbohren alles) und Dino-Reiter B (zu schwach). Dafür müsste man die Mechanik ändern (z. B. weniger Ziele). Knapp außerhalb: Schwert A 19,5, Falknerin C 15,2, Fallen C 13, Bär B/C 13,5/12,7, Fackel A 12,7, Reiter C 12,2, Eis C 7.
    - **Owner:** `startRound` füllt das Gold auf 999.999 auf, wenn `OWNER` (vom Server bestätigt) und nicht online im Team; `lbSubmit` schickt für Owner nichts an die Rangliste; `useProfile` setzt `OWNER` zurück.
55. **v0.52 Abgleich fertig (Sandra: „mach die Abgleiche so, dass es passt“):** **72 von 74 ausgebauten Pfaden** liegen in ihrer Gruppe (A 14–16, B 12–14, C 10–12 Runden); Bärenkrieger C 12,5 und Falknerin C 14,5 liegen 0,5 darüber (Messrauschen).
    - Neue Stellschrauben in `applyTune`: **`TUNE[t][2]`** = Schaden von Stufe 2 der ganzen Truppe (nie unter Stufe 1; genutzt bei Wettermacher, Balliste, Sternenrufer, je 0,2–0,3), **`am/bm/cm`** = Mechanik je Pfad (Ziele `multi`, Einschlag `mR`/`splash`, `shards`, `pierceN`, neues **`bpn`** = wie viele Dinos ein Balliste-Bolzen höchstens durchbohrt, Standard 99). Ziele sinken innerhalb eines Pfads nie von Stufe zu Stufe.
    - **Schutzregel genauer:** Jede Stufe macht mindestens den **Gesamtschaden pro Sekunde über alle Ziele** (Schaden × Ziele ÷ Tempo) der vorigen. Mehrfach-Pfade dürfen dadurch pro Ziel weniger Schaden machen, behalten aber ihre Ziele.
    - Ausbau-Texte werden angepasst: „x Schaden“, Zahl der Ziele („trifft 3 Dinos“, „alle in Reichweite“ → „bis n Dinos“), „betäubt x s“, „durchbohrt n“.
    - Endgültige Faktoren stehen in `TUNE` (Testskripte `l5fix*.py` im Scratchpad, nicht im Repo).
56. **PIN zurücksetzen (Sandras Wunsch „wirklich wichtig“):** PINs sind mit bcrypt verschlüsselt und können **nicht ausgelesen** werden. Stattdessen `supabase-pinreset.sql` mit `uw_admin_setpin(p_name, p_newpin)`: prüft 4 Ziffern, setzt neuen bcrypt-Hash, `fails=0`, `locked_until=null`; Spielstand/Name/Bild bleiben. Kein Ausführrecht für `anon`/`authenticated` → nur im Supabase-SQL-Editor nutzbar. Lokal mit Postgres 16 getestet (Sperre nach 5 Fehlversuchen wird aufgehoben, neue PIN geht, alte nicht, Spielstand bleibt, als `anon` „permission denied“). Bärenkrieger C / Falknerin C (0,5 über dem Ziel) reagieren nicht auf Schaden/Wirkung – ihre Stärke kommt aus den gemeinsamen Pfad-C-Fähigkeiten (Beben/Volltreffer); unverändert gelassen.
57. **v0.53 VERSUS 1 gegen 1 (Sandras Idee, mit ihr geplant: Runden gleichzeitig · 3 Stufen + Spezial · ohne Ränge/Dorf · endlos bis einer fällt):**
    - **Lobby:** dritter Modus-Knopf **VERSUS 1 GEGEN 1** (`NET.vs`, mit `map`/`start` verschickt). Höchstens 2 Spieler (ein Dritter bekommt „Die Versus-Lobby ist voll“), START erst bei genau 2 („WARTE AUF GEGNER“). Lobby zeigt Bilanz `SV.vs={w,l}`. Schwierigkeit wählbar wie sonst.
    - **Jeder rechnet sein eigenes Spiel** (`isClient()` ist im Versus immer falsch, `isMulti()` auch → keine Team-Stärke, eigene Kasse, eigener Held). **Gleiche Wellen:** `makeRound` läuft mit festem Zufall aus Lobby-Code + Runde (`vsSeeded`), auch für die Vorschau. Keine Zufalls-Ereignisse, kein TEMPO x2, kein AUTO/LOS! (CSS-Klasse `vsm` am `#game`).
    - **Fair:** `RK()` = 0 und `VILB()` = 0 im Versus (`vsAct()`), also 20 Dorf-Leben, normales Startgold und Preise. Owner-Gold gilt online nicht.
    - **Runden gleichzeitig:** `spawnTick` startet die nächste Runde erst, wenn `VS.go` sie freigibt. Wer fertig ist, meldet `vsdone`; der **Gastgeber** gibt mit `vsgo` die nächste Runde frei, wenn beide fertig sind – spätestens 25 s nach dem Ersten (`VS.waitT`). Danach 4 s Pause. Anzeige „RUNDE n GESCHAFFT · WARTE AUF DEN GEGNER …“. Ab Runde 30 geht es endlos weiter („WEITER BIS EINER FÄLLT!“, Boss in Runde 30 wie sonst).
    - **SCHICKEN** (Knopf `#vsb`, Fenster `#vsp`, `vsOffers()`; Preise steigen mit der eigenen Runde r): Dino-Trupp 6 × mittlerer Dino (40 + 4r) · Schnelle Läufer 8 × schnellster Dino, +35 % Tempo (80 + 6r) · Flieger 5 × (90 + 6r, nur wo die Welt Flieger hat) · Schild-Dinos 4 × größter Dino mit Schild 60 % (120 + 8r) · Mini-Boss (300 + 15r) · **BOSS** der Welt (1.000 + 40r, einmal pro Runde). Ereignis `vssend` → beim Gegner Ansage „AARON SCHICKT: BOSS“ und die Dinos laufen nacheinander los (`VS.sq`, auch zwischen den Runden). Leben richten sich nach der aktuellen Runde des Empfängers.
    - **Anzeige:** oben links `#vsbar` mit Bild, Name, Runde und Leben des Gegners (`vsst` jede Sekunde); rutscht unter die Boss-Leiste, wenn ein Boss da ist.
    - **Ende:** Dorf fällt → `vsEnd(false)` + `vsover` an den Gegner → dort „GEWONNEN!“. MENÜ = Aufgabe; Verbindung weg/Gegner weg → Sieg. Belohnung: Sieg +50 Knochen, Niederlage +15, beide EP = Dinos + 5 × Runde; kein Map-Fortschritt, keine Rangliste. Gastgeber hat **REVANCHE** (startet beide neu).
    - Getestet mit echten Verbindungen (PC-Gastgeber gegen iPhone, dazu ein Dritter): alles oben genannte inkl. gleiche Wellen (Runden 1/2/5/12 identisch), Boss kommt beim Gegner an, Warten auf den Gegner, Revanche, Aufgabe. Alter Team-Multiplayer (`mp3`) und Einzelspiel-Tests weiter grün. **Preise der Angebote nicht auf Balance getestet** – Sandra testet.
16. **Sound und Musik (v0.13, Sandras Wahl):** alles live im Browser erzeugt (keine Audiodateien), Retro-Klang. Musik: eigenes Stück fürs Menü, je Welt eins (Steinzeit-Trommeln, Flöte, Tonleiter der Welt), schnelle Boss-Musik ab Boss-Auftritt. Effekte für alle Aktionen. **Ton-Knopf** (Lautsprecher) auf dem Startbildschirm oben rechts und im Spiel neben MENÜ: AN (Musik + Effekte) → FX (nur Effekte) → AUS, wird gespeichert. Klang von Sandra bestätigt.
13. **Level-System (Sandras Wahl):** Aufstieg **mit Gold** über den AUSBAUEN-Knopf im Info-Fenster, **5 Stufen**, **Werte + Aussehen** ändern sich, **zwei Pfade wie bei BTD 6**: Stufe 2 ist für alle gleich, bei Stufe 3 wählt man Pfad A (orange) oder B (blau) und baut darauf bis Stufe 5 weiter. Verkaufen bringt 60 % von allem, was in die Truppe gesteckt wurde (`spent`).

    | Truppe | Stufe 2 | Pfad A (Stufe 3 / 4 / 5) | Pfad B (Stufe 3 / 4 / 5) |
    | --- | --- | --- | --- |
    | Bogenschütze | Metallbogen: Reichweite 3,5 Felder · 60 | **Schnellschütze:** Stahlbogen 0,7 s · 110 / Laserbogen 0,5 s · 180 / Doppel-Laser 0,4 s + 2 Pfeile auf 2 Dinos · 320 | **Scharfschütze:** Zielfernrohr 2 Schaden · 110 / Plasmapfeil 3 Schaden + 4,5 Felder · 200 / Panzerbrecher 5 Schaden, durchschlägt Panzer · 350 |
    | Bauer | Metallhacke: 15 Gold · 60 | **Großbauer:** Maschinenpflug 25 Gold · 120 / Hydrokultur 40 · 220 / Goldfabrik 70 · 400 | **Schnellernte:** Erntemaschine alle 4,5 s · 120 / Ernte-Roboter 3,5 s + 20 Gold · 220 / Nano-Ernte 2,5 s + 25 Gold · 400 |
    | Steinwerfer | Eisenarm: Reichweite 46 · 80 | **Felsbrocken:** Eisenkugel 3 Schaden, Radius 18 · 150 / Plasmakugel 5 · 240 / Meteor-Kanone 8, Radius 22 · 400 | **Schleuder:** Schleudermaschine alle 1,4 s · 150 / Flak-Schleuder 1,1 s + trifft Flieger · 240 / Plasma-Hagel 0,7 s · 400 |
    | Schwertkämpfer | Bronzeklinge: 3 Schaden · 70 | **Wirbelschlag:** Stahl-Doppelhieb 2 Dinos · 130 / Energie-Wirbel 3 Dinos + 4 Schaden · 220 / Plasma-Sturm alle in Reichweite + 5 Schaden · 380 | **Riesenschwert:** Titanklinge 5 Schaden · 130 / Energieklinge 8 · 220 / Bossbrecher 12 + doppelt gegen Bosse · 380 |
    | Dino-Reiter | Metallsattel: alle 6,5 s · 100 | **Wilder Ritt:** Turbo-Ritt rammt 2 · 180 / Stampede-Motor 3 + 9 Schaden · 280 / Robo-Herde 5 + 12 Schaden · 450 | **Schwerer Reiter:** Panzerhelm 12 Schaden · 180 / Cyber-Reiter 20 + alle 5 s · 280 / Donner-Mech 35 · 450 |

    **Aussehen – mit jedem Ausbau futuristischer (Sandras Wunsch):** Die Stufen heißen Zeitalter und stehen im Info-Fenster („STUFE 4 · HIGHTECH“).
    1 **Steinzeit** (Holz, Fell) · 2 **Metall** (Stahl-Stirnband, Stahlbogen, Bronzeklinge, Eisenkugel) · 3 **Maschine** (Weste in Pfadfarbe, Stahl-Schulterplatten, Schutzbrille mit Leuchtpunkt, erste Leuchtteile an den Waffen) · 4 **Hightech** (Chrom-Rüstung, Helm mit Leuchtkamm, Neon-Visier und Neon-Gürtel, Neon-Waffen; Pfeile werden Laserpfeile, Steine Plasmakugeln, Schwerthiebe leuchten; Sockel aus Metall mit Neon-Lichtern; Reittier-Dino mit Chrom-Panzer) · 5 **Zukunft** (weißes Chrom, Antenne, Brust-Leuchtstreifen, Energie-Aura in Pfadfarbe statt Gold). Neonfarben: Pfad A orange, Pfad B cyan. Punkte unter der Truppe zeigen die Stufe.
14. **30 Runden je Map, Boss in Runde 30.** Runde 1 nur der schwächste Dino der Welt (Welt 1: nur Dodos), dann kommen nach und nach stärkere dazu, später fallen die schwachen weg. Nach jeder Runde 4 Sek. Pause und Bonus-Gold (10 + 3 × Runde). Nach Runde 30: Sieg-Bildschirm „Das Dorf ist gerettet!“. Das Schwierigkeits-Verhältnis der Maps bleibt: Welt 1 leicht … Welt 4 knapp.

## Aktueller Stand (v0.53)

- Startbildschirm mit animierter Pixel-Szene; Map-Auswahl mit Vorschaubildern, Sternen und Schwierigkeit.
- 5 Maps, prozedural gezeichnet (Boden, Wege, Deko, Dorf mit Höhle, Zelten und Lagerfeuer), Dino-Fußspuren an den Eingängen, Partikel je Map (Sand, Blätter, Glut, Schnee, Vulkanrauch).
- Hochkant dreht sich die Map (Koordinaten werden getauscht); Truppen und Grok bleiben dabei erhalten.
- Gold: Startgold je Map, Belohnung je Dino-Art (siehe Tabellen). Truppen verkaufen bringt 60 % zurück.
- Ungültige Plätze zeigen ein rotes X und kurz den Grund. Am PC folgt eine Vorschau der Maus.
- Antippen einer Truppe öffnet das Info-Fenster (siehe 12) und zeigt die Reichweite als grauen Kreis (beim Reiter die Route). Jede Truppe zählt ihre besiegten Dinos (`kills`), der Bauer sein geerntetes Gold (`earned`). Jede Truppe hat `lvl`, `path`, `spent`, `multi`.
- Im Antipp-Modus (Truppe antippen statt ziehen) wird der runde Knopf zu einem roten X zum Abbrechen.
- **Runden-System (v0.9):** Jede Map hat `roster` (Dinos von schwach nach stark), `boss` und `wv` = [Stärke Runde 1, Zuwachs je Runde, Boss-Faktor, Steilheit]. `makeRound(n)` stellt die Runde zusammen: Anzahl wächst langsam (≈ 4 → 25, Compsognathus als Schwarm ×3, Flieger ×½), die Stärke kommt über zähere Dinos (`mul` = Rundenstärke / Leben aller Dinos). Flieger werden nur mit √mul zäher (nur Bogenschützen treffen sie). Gold pro Dino wächst mit √mul. Runde 30 = 2 stärkste Arten als Begleiter + Boss.

  | Map | roster | Boss | wv |
  | --- | --- | --- | --- |
  | 1 Dünental | Dodo, Compsognathus, Gallimimus, Parasaurolophus | Raptor | 12 / 0,3 / 0,9 / 1,7 |
  | 2 Oase | Iguanodon, Dilophosaurus, Utahraptor, Argentavis, Triceratops | Deinosuchus | 18 / 0,3 / 0,8 / 1,7 |
  | 3 Wald | Ankylosaurus, Brontosaurus, Brachiosaurus, Argentinosaurus | T-Rex | 20 / 0,3 / 2 / 1,7 |
  | 4 Vulkan | Therizinosaurus, Yutyrannus, Quetzalcoatlus, Spinosaurus, Giganotosaurus | Glutzahn-Rex | 22 / 0,3 / 1,2 / 1,7 |
  | 5 Gletscher | Carnotaurus, Ceratosaurus, Majungasaurus (Panzer), Allosaurus | Frostzahn-Rex | 34 / 0,3 / 1,6 / 1,7 |

  **Balance-Test v0.9** (Bot baut 12 Truppen in fester Reihenfolge auf die Plätze mit der meisten Weg-Abdeckung und baut danach immer das billigste Upgrade aus, Pfade abwechselnd): Welt 1 gewonnen mit 20 Leben (Raptor besiegt), Welt 2 mit 12 (Deinosuchus kommt durch), Welt 3 mit 10 (T-Rex kommt durch), Welt 4 mit 2 (ein paar Flugsaurier + Glutzahn-Rex kommen durch), Welt 5 „Extrem“: der Bot übersteht alle Runden und verliert erst am Frostzahn-Rex. Eine Map dauert so 15–27 Min. Spielzeit.
- **Grundwerte der Dinos** (werden pro Runde mit `mul` multipliziert). Welt 1:

  | Dino | Rolle | Leben | Tempo | Gold | Dorf-Schaden |
  | --- | --- | --- | --- | --- | --- |
  | Dodo | Anfänger, langsam | 3 | 13 | 3 | 1 |
  | Compsognathus | Schwarm (6–10 dicht hintereinander) | 1 | 24 | 1 | 1 |
  | Gallimimus | schnell | 3 | 34 | 4 | 1 |
  | Parasaurolophus | groß, zäh | 14 | 11 | 10 | 2 |
  | Raptor (Boss) | Boss, gelber Lebensbalken, Ansage | 70 | 19 | 60 | 6 |

  Welt 2–4 (Rolle: P = Panzer, F = Flieger, B = Boss):

  | Welt | Dino | Rolle | Leben | Tempo | Gold | Dorf-Schaden |
  | --- | --- | --- | --- | --- | --- | --- |
  | 2 | Iguanodon | Grundtyp | 6 | 14 | 5 | 1 |
  | 2 | Utahraptor | schnell | 5 | 30 | 6 | 2 |
  | 2 | Dilophosaurus | Gruppe | 6 | 22 | 4 | 1 |
  | 2 | Triceratops | P | 13 | 11 | 12 | 2 |
  | 2 | Argentavis | F | 7 | 24 | 6 | 1 |
  | 2 | Deinosuchus | B | 110 | 11 | 100 | 8 |
  | 3 | Ankylosaurus | P | 14 | 10 | 9 | 2 |
  | 3 | Brachiosaurus | Riese | 24 | 8 | 14 | 3 |
  | 3 | Brontosaurus | Riese | 20 | 9 | 12 | 3 |
  | 3 | Argentinosaurus | größter Riese | 36 | 7 | 20 | 4 |
  | 3 | T-Rex | B | 150 | 13 | 150 | 10 |
  | 4 | Spinosaurus | zäh | 14 | 15 | 14 | 3 |
  | 4 | Giganotosaurus | sehr zäh | 22 | 14 | 18 | 4 |
  | 4 | Therizinosaurus | flott | 9 | 20 | 10 | 2 |
  | 4 | Yutyrannus | flott | 10 | 18 | 10 | 2 |
  | 4 | Quetzalcoatlus | F | 9 | 24 | 10 | 2 |
  | 4 | Glutzahn-Rex | B (eigener Hybrid) | 240 | 12 | 200 | 12 |

  **Regeln:** Panzer nehmen von Pfeilen nur halben Schaden (graue Funken). Flieger folgen dem Weg in der Luft (Schatten am Boden); nur Bogenschützen treffen sie (Steine, Schwert und Reiter nicht). Beim ersten Flieger und bei jedem Boss erscheint eine rote Ansage.
  **Startgold je Map:** 150 / 200 / 250 / 300 / 350. Quetzalcoatlus hat seit v0.9 Grundleben 7 (vorher 9).
- **Welt 5 (v0.10):**

  | Dino | Rolle | Leben | Tempo | Gold | Dorf-Schaden |
  | --- | --- | --- | --- | --- | --- |
  | Carnotaurus | schnell, Hörner | 10 | 24 | 10 | 2 |
  | Ceratosaurus | Nasenhorn, Rückenzacken | 14 | 17 | 12 | 2 |
  | Majungasaurus | P (Panzer), Stirnknubbel | 18 | 14 | 14 | 3 |
  | Allosaurus | groß, rote Augenkämme | 26 | 15 | 20 | 4 |
  | Frostzahn-Rex | B, eigener Eis-Hybrid | 280 | 12 | 250 | 14 |
- **Platzieren per Drag & Drop:** Runder Knopf → Leiste öffnet sich → Truppe festhalten, auf die Karte ziehen, loslassen. Beim Ziehen klappt die Leiste zu; Vorschau mit Reichweite und grün/rot; am Handy schwebt die Figur 40 px über dem Finger (`DRAG_LIFT`). Antippen, dann auf die Karte tippen geht weiterhin. Beim Start einer Map ist die Leiste offen.
- **Ladebildschirm** nach PLAY: Grok rennt vor dem Raptor weg, Fortschrittsbalken („Zeichne Map 3 · Wald“), zufälliger Tipp, mindestens 1,4 Sek. sichtbar.
- Behoben: Wer in der Map-Auswahl sehr schnell eine Map antippte, bekam manchmal eine andere Map (Vorschaubilder überschrieben die laufende Map).
- Dorf-Lebensbalken über der Höhle (grün → gelb → rot, blinkt bei wenig Leben, wackelt bei Treffer) und Verloren-Bildschirm.
- **Animationen (v0.12):**
  - **Map-Ladebildschirm** je Map in deren Farben (Dünen-Abend, Oase am Tag mit Palmen, Wald mit Tannen, Vulkan mit Glut, Gletscher mit Schnee), Grok wird vom **Boss dieser Welt** gejagt, Schritte „Zeichne das Gelände … Die Dinos wittern dich …“, mindestens ≈ 1,7 Sek. Auch NOCHMAL geht über diesen Bildschirm.
  - **Überblendungen** (`fadeTo`) zwischen Start, Laden, Auswahl und Spiel.
  - **Spielwelt:** Dinos wippen beim Laufen, Flieger schweben auf und ab, besiegte Dinos kippen um und verblassen (Flieger stürzen ab). Truppen atmen leicht, fallen beim Platzieren von oben herein (Staub + kleines Wackeln), Ausbau zeigt einen Lichtstrahl mit Ring in Pfadfarbe. Grok atmet im Stand und wirbelt beim Laufen Staub auf. Wolkenschatten ziehen über die Karte, Vogelschwärme fliegen vorbei (nicht auf dem Vulkan), Wasser glitzert in Wellen, Funken steigen vom Lagerfeuer, Steine werfen Schatten. Der Bildschirm wackelt bei Boss-Auftritt, Boss-Sieg und Treffern am Dorf (aus, wenn das Gerät „Bewegung reduzieren“ eingestellt hat).
  - **Oberfläche:** Map-Karten gleiten nacheinander herein, Knöpfe geben beim Drücken nach, Info-Fenster/Hinweise/Ende-Fenster springen auf, das Gold hüpft bei Gewinn, **große Ansagen in der Mitte** („RUNDE 5“, „BOSS!“ mit Name, „GEHEIME RUNDE!“), die nach 0,9 Sek. verschwinden.

## Aufbau von `index.html`

- **Koordinaten:** Raster 24 × 14 Kacheln à 16 px → Spielfläche 384 × 224 px, per CSS hochskaliert (`image-rendering: pixelated`). Hochkant wird x/y getauscht (224 × 384).
- **`MAPS`:** je Map `paths` (Wegpunkte in Kacheln, Start außerhalb des Rands), `village`, `theme`, `seed`, `roster`, `boss`, `wv`, optional `water`, `lake`, `volcano`, `lava`, `specials`, `decos` (Anzahl und Gewichtung der Deko-Typen; die Anzahl wird für die größere Vollbild-Fläche hochgerechnet).
- **Vollbild:** `calcSize(portrait)` macht die Karte so breit/hoch wie der Bildschirm; `MX`/`MY` = Rand um die 24×14-Spielfläche, `tp()` rechnet Kacheln in Pixel inkl. Rand. `extendTo()` verlängert Wege (und das Lava-Ende) bis über den Bildschirmrand. `NOMARGIN` für die Vorschaubilder. `fit()` füllt den Bildschirm (cover), `rebuildKeep()` zeichnet bei Drehen/Größenänderung neu und behält Truppen und Grok an ihrem Platz. `goFull()` = Browser-Vollbild bei PLAY.
- **Runden:** `ROUNDS`, `SECRET_MAP` (= 4, Welt 5 hat die geheime Runde 31), `GAP` (Abstand je Dino-Art), `budget(n)`, `makeRound(n)`, `spawnTick` (Warteschlange `wave.q`), `startRound`, `endRound`, `updateRound` (HUD `#rnd`), `winGame(art)` mit `'legend'` (Nachtstachel besiegt) / `'escaped'` (entkommen) / normal.
- **`TH`:** Farbpaletten je Thema. **`D`:** Deko-Zeichenfunktionen (Bäume, Felsen, Höhle, Zelte …).
- **`build(keep)`:** zeichnet die Map pixelweise in den Cache, setzt `blocked` (Wasser/Lava/Vulkan), platziert Deko, füllt `OBST` (Hindernisse fürs Platzieren). `keep=true` behält Truppen und Gold.
- **Sprites:** Zeichenketten-Arrays + Palette → `paint()`, danach `outline()` (Grok mit roter Umrandung), `flipC()` für Blickrichtung links.
- **`UNITS` / `ORDER`:** Werte der 5 Truppen. `makeUnit`, `canPlace`, `tryPlace`, `sellSel`.
- **Dinos:** `DSPR` (Pixel-Zeichenketten je Dino, 2 Bein-Bilder; Flieger mit `fly:1` haben 2 ganze Flügelschlag-Bilder in `legs` und sind von oben gezeichnet) → `DS` (fertige Bilder, auch gespiegelt und weiß für Treffer). `DINOS` = Werte. `spawnDino`, `spawnTick` arbeiten den `plan` der Map ab: `[Dino, Anzahl, Abstand, Pause danach]`. Größere Dinos werden automatisch höher getroffen (`hy`) und haben größere Trefferzonen.
- **Flieger:** folgen `PATHS` wie alle anderen (`pathOf(d)`), `FLY_ALT` = Flughöhe beim Zeichnen, `jit` = kleine seitliche Abweichung. `frontDino(…, air)` – nur der Bogenschütze übergibt `air=true`.
- **Drag & Drop:** `drag`, `dragPos`, `endDrag`, Bild `#dragimg`, Listener auf `bar` (pointerdown) und `window` (pointermove/up/cancel).
- **Spiel-Layout:** `#stage` (Karte, ganzer Bildschirm, Randfarbe = Bodenfarbe der Map), `#hud` (schwebend), `#tip` (unten), `#bar` (Seitenleiste, Klasse `open`), `#tbtn` (runder Knopf), `setPanel(offen)`. `fit()` skaliert die Karte so groß wie möglich ohne Abschneiden.
- **Laden:** `startLoading()` (Schrift + Vorschaubilder Map für Map, Fortschritt in `#lfill`), `loadMap(i)` (Map-Ladebildschirm, baut die Map und ruft `startMap(i,true)`), `renderLoad()` mit `LSCENE`/`setLoadScene()`, `fadeTo(fn)` + `#fade` für Überblendungen.
- **Hauptmenü & Speicherstand:** `SV` (`loadSave`/`save`, Schlüssel `uw_save`: `xp`, `bones`, `best[map]={r,w,l,legend}`, `ach`, `st`), `lvlOf`, `ACH` + `checkAch()` (jede Sekunde im Spiel), `recordGame(gewonnen,art)` (einmal pro Spiel, `gameRecorded`), `medalOf`, `recText`, `renderHub`, `openPanel('troops'|'ach'|'rec')`, `goHub()`. Bildschirm `#hub` mit `#hcv` (nutzt `renderTitle(dt,hctx)`).
- **Neue Truppen:** `NT` (Aussehen: Kopf, Haare, Kleidung, `top`/`prop`-Zeichnung), `NBODY`/`NHEAD`, `mkNew()` (Bau-Funktion für `LOOK`), `MAT` (Fellmatte als Sockel), `CAT`. Werte in `UNITS`, Ausbau in `UPG`, `NEWORDER`, `BONES` (Knochen-Preis), `avail()` (freigeschaltete Truppen), `buildBar()`. Verhalten: `newUnitTick()`, `pickTargets()`, `shoot()` (Geschoss-Arten `spear`, `sling`, `fire`, `eagle`, `harpoon`), `kindHit()`, `traps`, `boomers`. Wirkungen auf Dinos: `slowT/slowV`, `weakT/weakV`, `burnT/burnD`, `stunT`. Trommler/Maler-B setzen pro Bild `u.buf`/`u.dbuf`; alle Abklingzeiten laufen mit `dt*u.buf`. `hitDino(d,dmg,pfeil,quelle,leise)`. Speicherstand: `SV.unl`, `SV.gift`.
- **Sound:** `AU` (AudioContext, Busse `master`→Kompressor, `mus` mit Echo, `fx`; `mode` 0/1/2, gespeichert als `uw_ton`), `initAudio()` (erst beim ersten Tippen auf PLAY oder den Ton-Knopf – Browser erlauben Ton erst nach einer Berührung), `tone()`/`noise()` als Instrumente, `SFX` (Name → [Mindestabstand, Klang]) + `sfx(name)`, `SONGS` (je Lied Tempo, Grundton, Tonleiter, Melodie-Klang, Trommel-/Bass-Muster als „x...“-Text; Melodie wird aus `seed` erzeugt) + `playMusic(name)` und ein Sequenzer per `setInterval`. Musik pausiert, wenn der Tab im Hintergrund ist. Knöpfe `.snd`, `cycleSnd()`, `renderSnd()`. Klick-Klang für alle Knöpfe außer Truppen-Leiste und Ausbau (die haben eigene Klänge).
- **Animationen:** `corpses`/`drawCorpse`, `clouds`/`CLOUDS`, `birds`, `anim.wave`, `shake(t,a)`/`shakeT` (beachtet `RM` = Bewegung reduzieren), `u.drop` (Einfallen), Effekt `beam` (Ausbau-Lichtstrahl), `banner(html,klasse)` + `#banner` für die großen Ansagen, `#gold.bump`.
- **Dorf:** `VIL` (Position), `vhp`/`VHP`, `hurtVillage`, `loseGame`, `drawVillageBar`, Overlay `#over`.
- **`update(dt)`:** Grok, Partikel, Dino-Spawn und -Bewegung entlang `PATHS`, Truppenlogik, Pfeile und Steine (Flugbahn mit Vorhalt), Effekte.
- **`render()`:** Cache, Effekte, nach y sortierte Figuren, Projektile, Lebensbalken, Goldzahlen (eigene 3×5-Pixelziffern).
- **Bildschirme:** `show('start'|'load'|'select'|'game')`, `startMap(i)`, Vorschaubilder über `startLoading()`.
- **Info-Fenster:** `#info`, `renderInfo()` (alle 0,3 Sek. aktualisiert, solange offen), `unitStats(u)`, `DESC`. `showSel()` zeigt/versteckt es je nach `sel`. Die Ausbau-Knöpfe (`#iupg`) werden nur neu gebaut, wenn sich Stufe, Pfad oder „genug Gold“ ändert – sonst gingen Antipper verloren.
- **Ausbau:** `UPG` (Daten je Truppe: `l2`, `a`, `b`), `PCOL` (Pfadfarben), `nextUpg(u,pfad)`, `buyUpg(pfad)` (übernimmt die neuen Werte mit `Object.assign`). Fähigkeiten: `multi` (Bogen: Pfeile auf mehrere Dinos, Schwert: mehrere Treffer, Reiter: mehrere Rammstöße), `pierce` (Panzer egal), `air` (Steinwerfer trifft Flieger), `bossX` (Schaden gegen Bosse). `frontDinos()` liefert die vordersten n Dinos.
- **Aussehen der Stufen:** `unitSpr(typ,stufe,pfad)` baut die Figuren-Bilder je Stufe/Pfad (Cache `SPRC`) über `LOOK` (je Truppe: Bau-Funktion `mkArcher`/`mkFarmer`/…, Kleidungs- und Kopfschmuck-Zeichen, Helm-, Augen-, Schulter-, Gürtel- und Antennen-Position), `weaponFor()` (Waffenfarben je Stufe, an die Bau-Funktionen als `w`), `PCLOTH`, `NEON` (Pfadfarben), `CHROME`, `ERA` (Zeitalter-Namen). `baseOf()`/`metalize()` machen ab Stufe 4 Metall-Sockel mit Neon-Lichtern (`BASE_ACC`). Geschosse mit `neon` werden als Laser/Plasma gezeichnet. `iconFor(typ,stufe,pfad)` liefert das Bild fürs Info-Fenster. `drawRank()` = Stufen-Punkte, goldene Kontur bei Stufe 5 über `DI()`/`GLOW`/`goldOf()`.
- Schrift: „Press Start 2P“ von cdn.jsdelivr.net.

## Offen / nächste Schritte

1. Alle Welten, Bosse und das Easter Egg sind fertig. Nächstes nach Sandras Wunsch (siehe unten).
3. Runden-System ist fertig (30 Runden), LOS!-Knopf mit Bonus seit v0.23. Map-Dauer (15–27 Min.) nach Testspielen prüfen.
4. Helden: Grok, Kira, Bruk, Lira sind drin (siehe 24). Weitere Helden nach Sandras Wunsch; Balance nach Testspielen.
5. Die 16 neuen Truppen sind drin (siehe 18). Ihre Balance ist nur grob getestet (jede einzeln auf Stufe 5) – nach Sandras Testspielen anpassen. Offen: ob man sie lieber sofort statt über Knochen haben soll.
6. Balancing nach Testspielen, Spieltitel bestätigen. Sound/Musik (v0.13) hat Sandra angehört und für gut befunden.

## Abweichungen vom Konzept-Doc

Das Doc wurde vor der Umsetzung geschrieben. Es nennt andere Maps (Grünes Tal, Nebelsumpf, Feuerberg, Eisgletscher, Große Höhle), Feuersteine als Währung und andere Turmtypen (Steinschleuderer, Speerwerfer, Feuerstelle, Katapult, Schamane). **Umgesetzt und gültig sind die Maps, das Gold und die fünf Truppen aus dieser Datei.** Weiterhin brauchbar aus dem Doc: Häuptlinge, Belohnungssystem, Leben, Wellen.

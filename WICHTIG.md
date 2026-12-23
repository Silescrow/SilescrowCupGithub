# WICHTIG – Silescrow Cup

Diese Datei liest jeder Claude-Account **vor jeder Arbeit** an Silescrow Cup – und trägt danach unter „Zuletzt gemacht“ ein, was er gemacht hat.

## Regeln für BEIDE Claude-Accounts (gilt für alle Spiele von Erdal / GitHub „Silescrow“)
Erdal arbeitet gleichzeitig mit **zwei Claude-Pro-Accounts** an seinen Spielen. Ihr arbeitet zusammen – diese Datei ist euer gemeinsames Gedächtnis. Mit Erdal immer **Deutsch** reden.

**Aufbau – jedes Spiel hat genau zwei Repos:**
- **Spiel-Repo** (Name + „Github“, z. B. SilesmonGithub): Version zum Spielen über GitHub Pages `https://silescrow.github.io/[Repo-Name]/`, nur die nötigen Spieldateien, Hauptdatei immer `index.html`.
- **Backup-Repo** (nur der Name, z. B. Silesmon): alle Dateien in **denselben 10 Ordnern bei JEDEM Spiel** (leere Ordner mit LIESMICH.md „noch leer“; Besonderes in Unterordnern; Namen mit Punkt, Leerzeichen, echten Umlauten; Dateinamen mit Leerzeichen statt Unterstrichen):
  `01. Hauptmenü und App` · `02. Spielplan und Texte` · `03. 3D Modelle` · `04. Figuren` · `05. Bilder und Grafiken` · `06. Icons und Symbole` · `07. Musik` · `08. Geräusche und Stimmen` · `09. Alt und Reserve` · `10. Alle Versionen` (**nur die neueste Version** – neue hochladen, die vorige dort löschen). Dazu README.md mit Übersicht und Spielplan in `02.`
- **PC-Fassung** (nur Siles Empire): liegt seit 17.12.2026 **im Spiel-Repo SilesEmpireGithub, Ordner `PC-Fassung/`** (das Repo SilesEmpireDesktop gibt es nicht mehr). GitHub baut bei **jeder Spiel-Änderung automatisch** den Windows-Installer (`.github/workflows/pc-fassung.yml`, Releases) – **immer dieselbe Version wie das Spiel** (VER in index.html), nichts extra eintragen. Original-Modelle kommen 1:1 aus dem Backup (`PC-Fassung/hd_map.txt`). Unter Releases liegt nur das neueste. Online spielen PC und Handy zusammen, wenn die Version gleich ist.

**Spiele:** Siles Empire (SilesEmpireGithub + Siles-Empire) · Silesmon (SilesmonGithub + Silesmon) · Silescrow Cup (SilescrowCupGithub + Silescrow-Cup) · Siles Island (SilesIslandGithub + Siles-Island). **Spiele nie mischen.**

**Arbeitsweise:**
1. Vor jeder Änderung den **neuesten Stand aller Repos des Spiels holen**, diese Datei lesen und die aktuelle Version prüfen. **Nichts überschreiben, nichts löschen, kein Force-Push.** (Einzige Ausnahme: die vorige Version in „10. Alle Versionen“.)
2. Hat sich kurz vorher etwas geändert (vom anderen Account), **Erdal zuerst Bescheid geben**, was neu ist.
3. Bei jedem Update die **Version einen Schritt erhöhen** (Siles Empire und Siles Island in 0,1-Schritten, Silesmon und Silescrow Cup in 0,01-Schritten – die aktuelle Version steht unten).
4. Bei jedem Update **beide Repos** aktualisieren: Spiel im Spiel-Repo, Backup im Backup-Repo (neue Version in „10. Alle Versionen“ hochladen und die vorige dort löschen, README und Spielplan anpassen).
5. **Nach jeder Arbeit unten bei „Zuletzt gemacht“ eintragen** (Datum, Uhrzeit, Version, was geändert wurde, was als Nächstes kommt) – in BEIDEN Repos des Spiels die gleiche WICHTIG.md.
6. Ein neues Spiel bekommt von Anfang an genau diesen Aufbau.

---

## Entwicklungsstand Silescrow Cup (Stand 23.12.2026)
**Aktuelle Version: V 1.1 · nächste: V 1.2** (neue Zählung seit 17.12.2026, Schritte +0.1; PC-Fassung hat immer dieselbe Version) · Spiel: https://silescrow.github.io/SilescrowCupGithub/

Browser-Fußballspiel **11 gegen 11** (man steuert alle Feldspieler), eine große HTML-Datei (deutsch), dazu sw.js/Manifest/Icons im Spiel-Repo. Zielgruppe: Jungs um 14, später Google Play Store.

**Schon im Spiel (laut bisherigen Notizen):**
- Hauptmenü mit Spielerkarten (Gold/Silber/Bronze/Standard), eigenes **Superteam**, Packs mit Spielwährung (Crows), Verkauf höchstens 75 % vom Pack-Preis.
- Modi: Freundschaftsspiel, **League** (Saison mit Kalender, Transferfenster), **Cup**/Champions Cup (K.-o.), **Hall of Fame**; Glücksrad nur beim allerersten Liga-Einstieg.
- **Konto Pflicht** beim ersten Start (**Silescrow ID**, Firebase-Projekt `silescrow-id`, E-Mail + 6-stellige PIN oder Passwort), Spielstand automatisch auf Handy + Cloud (☁️), Reset mit doppelter Bestätigung.
- **Online:** Freunde (Suche, Anfragen), Einladen im Hauptmenü, Spielraum für 2–4 (Teams automatisch, auch zusammen gegen KI), nur Freundschaftsspiele; privater Raum mit Schloss.
- Tricks (6), **Powershot**-Ring, Trainingspunkte frei an eigene Spieler (Feld „🏋 PUNKTE“), Admin-Bereich (🛡️, Geschenke/Codes, Sperren), Support-Chat.
- Vollbild automatisch beim ersten Antippen, Vollbild-Knöpfe zur Sicherheit.

**Offen / als Nächstes:** Play-Store-Vorbereitung; Währung evtl. „Scrows“; Positionen auf Karten mit Abzügen bei falscher Position; Trailer für TikTok. Vor großen Umbauten Erdal fragen; Testversionen nur als Datei schicken, nicht online stellen.

## Zuletzt gemacht (neueste oben)
- **23.12.2026, 02:30 – V 1.1: Silescrow ID** (Erdal: Firebase-Projekt `silescrow-id` statt `silescrow-cup`, alte Konten müssen nicht mitkommen). Eigene Web-App „Silescrow Cup“ im Projekt, Anbieter „Anonym“ eingeschaltet, Firestore-Regeln von Upscaler + Spielen zusammen veröffentlicht (Kopie: Backup „02. Spielplan und Texte/Firebase Regeln Silescrow ID.txt“). **Regeln gelten für alle Apps: nur ergänzen, nie mit einem Teil ersetzen** (auch nicht mit der firestore.rules aus Siles-Upscaler, dort fehlt der Spiele-Teil). `admins` gilt für alle Apps; Upscaler-Credits (`konten`) und Cup-Crows (im Spielstand) bleiben getrennt. Im Code: CFG + `FB_APP = 'silescrow-spiele'` (eigener App-Name, damit sich Upscaler und Spiele auf silescrow.github.io nicht gegenseitig abmelden; Siles Empire soll denselben Namen nutzen). Anmelden mit PIN oder Passwort; neue Ansicht „Wähle deinen Namen“ (vBeitritt), wenn es die Silescrow ID schon gibt, aber noch keinen Spieler. **Offen:** Test mit echtem Konto, Erdal in `admins` eintragen, Siles Empire umstellen (nutzt noch `silescrow-cup` und denselben Speicher `scKonto` → bis dahin melden sich beide Spiele gegenseitig ab). **`silescrow-cup` erst löschen, wenn Cup UND Siles Empire getestet sind und Erdal ausdrücklich Ja sagt.**
- **17.12.2026, 20:00 – V1.0 (neue Zählung) + PC-Fassung + Xbox-Controller** (Erdal: „Version 1.0 bei allen, danach immer weiter“, Cup bekommt einen Windows-Installer, später Steam + Google Play). Spielstand = bisherige V3.57. Anzeige überall „V 1.0“ (SPIEL_VERSION, Titel, Badges), sc-build 202612171950. **Ab jetzt +0.1: V1.1, V1.2 …** Neu: Xbox-Controller (Skript am Ende von index.html: im Spiel → simulierte Tasten WASD/K/Space/U/Q/E/Shift/P; in Menüs gelber Zeiger, A = antippen, B = zurück/✕), Toast „🎮 Controller verbunden“. PC-Fassung liegt im Spiel-Repo: `PC-Fassung/` + `.github/workflows/pc-fassung.yml` → baut bei jedem Push `SILESCROW.CUP.Setup.exe` (Release „SILESCROW CUP V1.0 (PC, Build n)“, ältere Releases werden gelöscht). Kein eigenes Repo, keine Mods. Backup „10. Alle Versionen“: nur noch „SILESCROW CUP V1.0.html“.
- **17.12.2026, 19:20 – Regel angepasst:** Jedes Spiel hat genau 2 Repos. Die PC-Fassung von Siles Empire liegt jetzt im Spiel-Repo SilesEmpireGithub (Ordner PC-Fassung/), SilesEmpireDesktop gibt es nicht mehr. An diesem Spiel nichts geändert.
- **17.12.2026, 12:45 – Aufgeräumt (Wunsch von Erdal: nichts Unnötiges, nur Doppeltes und Ersetztes gelöscht, nichts für spätere Epochen):** 8 alte App-Icons gelöscht (apple-touch-icon, apple-touch-icon2, icon-…, icon2-…) – benutzt werden nur apple-touch-icon3 und icon3-…; im Backup „Verworfen 04.jpg“ (= Durchgang 05 hinten.jpg) gelöscht.
- **17.12.2026, 12:35 – „10. Alle Versionen“: nur noch die neueste Version** (Wunsch von Erdal: weniger Dateien, die letzte Version ist die wichtigste). Regel bei allen Spielen angepasst: neue Version hochladen, die vorige dort löschen.
- **17.12.2026, 12:30 – Backup auf die einheitlichen 10 Ordner umgestellt** (bei allen Spielen gleich: 01. Hauptmenü und App · 02. Spielplan und Texte · 03. 3D Modelle · 04. Figuren · 05. Bilder und Grafiken · 06. Icons und Symbole · 07. Musik · 08. Geräusche und Stimmen · 09. Alt und Reserve · 10. Alle Versionen). Dateien nur verschoben (und einige Namen mit echten Umlauten), nichts gelöscht; README-Ordnertabelle neu. Am Spiel nichts geändert.
- **17.12.2026** – WICHTIG.md angelegt (gemeinsame Regeln für beide Accounts). Am Spiel nichts geändert.
- **15.12.2026** – Backup neu sortiert: 10 Ordner mit Punkt, Leerzeichen, Umlauten (z. B. „02. Hauptmenü Spielerkarten“ mit „01. Gold“ … „04. Standard“), Dateinamen mit Leerzeichen; in „10. Alle Versionen“ nur SILESCROW CUP V3.57; alter Verlauf zusammengefasst. Branch „wiederherstellung“ (alter Stand 24.10.) besteht noch – Erdal wollte ihn selbst löschen.
- **15.11.2026 – V 3.57:** Vollbild-Knöpfe wieder da (zur Sicherheit), automatisches Vollbild bleibt.
- 15.11.2026 – V 3.56: Einstellungsknopf im Spiel ganz rechts. V 3.55: Vollbild automatisch beim ersten Antippen.
- 14.11.2026 – V 3.54: Privater Raum (Schloss-Knopf, nur eingeladene Freunde).
- 05.11.2026 – V 3.52/3.53: Online-Räume (erstellen, beitreten, Freunde einladen, 4 Plätze).

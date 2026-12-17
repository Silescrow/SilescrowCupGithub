# SILESCROW CUP – PC-Fassung (Windows)

> **Für Claude (beide Accounts):** Regeln, Entwicklungsstand und „Zuletzt gemacht“ stehen in [../WICHTIG.md](../WICHTIG.md).

- **Automatisch:** Bei jeder Änderung am Spiel baut GitHub den Windows-Installer (`.github/workflows/pc-fassung.yml`). **Gleiche Version wie das Spiel** (`SPIEL_VERSION` in index.html) – nichts extra eintragen.
- **Herunterladen:** auf der Repo-Seite rechts unter **Releases** → `SILESCROW.CUP.Setup.exe` → starten. Es gibt immer nur das neueste Release.
- **Spielen am PC:** Vollbild (F11 wechselt). Tastatur: WASD/Pfeile laufen, Leertaste/J Schuss, K Pass, U Flanke, E Spezial, Q Spieler wechseln, Shift/L Sprint, P/Esc Pause. Maus in den Menüs.
- **Xbox-Controller** (auch ROG Ally): linker Stick/Steuerkreuz laufen, A Pass, B Schuss, X Flanke, Y Spieler wechseln, RB Spezial, RT/LT Sprint, Start Pause. In Menüs: Stick = Zeiger, A antippen, B zurück.
- **Keine Mods:** Das Spiel liegt verpackt im Programm (app.asar). Spielstände bleiben auf dem PC (feste Adresse 127.0.0.1:47821).
- Dateien: `main.js` (Fenster + kleiner Server nur auf dem PC), `preload.js`, `package.json`, `installer/` (Inno Setup, 10 Sprachen, Bilder aus dem Ladebildschirm, Symbol = App-Icon icon3).

@docs/STANDARDS.md

# Sudoku

Ein Sudoku als statische Web-App (PWA) für ältere Menschen: große Felder, große Zahlen, hoher Kontrast, immer ein leichtes Rätsel. Bedienung: Feld antippen, dann unten eine Zahl.

Die gemeinsamen Standards oben gelten, soweit sie auf eine statische Seite zutreffen. Hier steht nur, was dazukommt oder bewusst abweicht.

## Projekt

- Sichtbarkeit: öffentlich
- Sprache der Oberfläche: Deutsch
- Erreichbarkeit: öffentlich, kein Admin-Bereich, keine Anmeldung
- Deploy: automatisch per Webhook (`AUTO_DEPLOY=true`)
- Queue und Scheduler: keine

## Bewusst nicht enthalten

Das ist die wichtigste Produktregel. Nicht hinzufügen, auch nicht als Option:

- Notizen / Bleistiftmarkierungen
- Schwierigkeitsstufen oder andere Einstellungen
- Timer, Punkte, Statistiken, Werbung, Konten
- Ein Schalter für den Ton (gewünscht ist Ton ohne Einstellung)

Jede Einstellung ist etwas, das sich versehentlich verstellen lässt. Erlaubt sind nur: Feld wählen, Zahl setzen, Löschen, Neues Spiel (mit Rückfrage).

## Befehle

```bash
docker compose up --build   # App unter http://localhost:8080
npm ci && npm start         # ohne Docker: Schriften kopieren, statischer Server auf 8080
```

## Architektur

- Alles steckt in `public/`: `index.html` (HTML, CSS und JavaScript in einer Datei), `datenschutz.html` (Datenschutzseite, kleiner Link unter dem Titel, damit das Spielfeld nicht kleiner wird), `anleitung.html` (Regeln und häufige Fragen, von der Datenschutzseite aus verlinkt), `sw.js` (Offline-Cache), `manifest.webmanifest`, Icons.
- Rätsel werden im Browser erzeugt: volles Gitter per Backtracking, dann Zahlen entfernen, solange das Rätsel nur mit „Singles“ (einzige Kandidaten) lösbar bleibt. Nach jedem Entfernen zusätzlich Lösungszähler (genau eine Lösung). 38–42 Vorgaben.
- Spielstand in `localStorage` unter dem Schlüssel `sudoku-v1`. Schlüssel nicht umbenennen, sonst ist ein laufendes Spiel weg; bei Formatänderung alten Stand umwandeln.
- Falsche Eingaben: rote Fläche (`--error`) mit weißer Zahl (Wunsch der Spielerin). Falsch und gewählt: bleibt rot, Auswahl als schwarzer Ring plus gelber Innenring. Vergleich mit der Lösung, nicht mit Regelkonflikten.
- Design „Vela“: Farben als CSS-Variablen in `index.html` (`--page`, `--ink`, `--user`, `--selected` …). Keine weiteren Farben, Schatten oder Animationen außer 150 ms Einblenden der Meldungen. Nur das gewählte Feld wird markiert, keine Zeilen-/Spalten-/Zahlen-Hervorhebung.
- Schriften Plus Jakarta Sans und Inter selbst gehostet über `@fontsource/*` (npm). `npm run fonts` kopiert sie nach `public/fonts/` (nicht eingecheckt); das Dockerfile macht das in einer eigenen Stufe. Keine Anfragen an fremde Server.
- Ton (Wunsch der Spielerin): richtige Zahl = kurzer, leiser Zweiklang; gelöstes Rätsel = kleiner Tusch. Per Web Audio im Browser erzeugt, keine Audiodateien, funktioniert offline. Falsche Zahl: kein Ton.
- Suchmaschinen und KI-Suche: `robots.txt`, `sitemap.xml`, `llms.txt`, Linkvorschau (`vorschau.png`) und Schema.org. Neue Seiten in Sitemap und `llms.txt` eintragen. Fragen und Antworten in `anleitung.html` stehen doppelt (Text und JSON-LD), immer beide ändern. Nur wahre Angaben.
- Erklärtext gehört in `anleitung.html`, nicht in die Spielansicht (dort nur im `<noscript>`). Kein versteckter Text für Suchmaschinen.
- Die echte Domain steht nicht im Repo: `https://sudoku.example.com` ist ein Platzhalter, nginx ersetzt ihn durch den aufgerufenen Host (`sub_filter`). Unbekannte Adressen zeigen das Spiel mit Status 404.
- Datenschutzseite bei jeder Änderung an gespeicherten Daten, Protokollen oder fremden Diensten nachziehen; keine Speicherfristen nennen, die nicht am Server geprüft sind.
- Bedienung auch per Tastatur (Pfeile, 1–9, Entf/Backspace); jedes Feld hat ein `aria-label`.
- Nach Änderungen in `public/` die Konstante `VERSION` in `sw.js` erhöhen.

## Abweichungen von den Standards

- Kein Laravel, kein PHP, keine PostgreSQL: eine statische Seite braucht keinen Server-Code. Das Image ist `nginx-unprivileged`.
- Keine Pest-, Pint- oder Larastan-Schritte in der CI; stattdessen ein Smoke-Test des Images. Gitleaks, Trivy und Dependabot (Docker, Actions) bleiben.
- npm nur für die Schriften, kein Build-Schritt für den Code.
- Kein Devcontainer: zum Entwickeln reicht ein Browser und ein statischer Server.
- Ausnahme von „Keine persönlichen Daten“: `datenschutz.html` verlinkt das Impressum des Betreibers auf seiner Domain (Pflichtangabe zum Verantwortlichen). Name und Anschrift stehen nur dort, nicht im Repo.
- Inline-Skript und -Styles, daher `'unsafe-inline'` in der CSP; es gibt keine Benutzereingaben, die ins HTML gelangen.

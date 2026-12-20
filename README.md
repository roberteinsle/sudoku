# Sudoku

Ein einfaches Sudoku als Web-App (PWA): große Felder, hoher Kontrast, immer ein leichtes Rätsel, keine Einstellungen, keine Werbung.

## Schnellstart

```bash
docker compose up --build   # → http://localhost:8080
```

Ohne Docker: `npm ci && npm start` (kopiert die Schriften und startet einen statischen Server auf Port 8080).

Details stehen im Handbuch (`handbuch/`).

## Betrieb

GitHub Actions baut das Image und schiebt es nach GHCR, Coolify holt es nur (`deploy/docker-compose.coolify.yml`). Keine Datenbank.

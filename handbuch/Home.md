# Sudoku

Ein einfaches Sudoku ohne Werbung und ohne Einstellungen.

## So wird gespielt

1. Ein leeres Feld antippen. Es wird gelb.
2. Unten die passende Zahl antippen.
3. Eine falsche Zahl wird rot. Mit **Löschen** wird das gewählte Feld wieder leer.
4. Wenn alles richtig ist, erscheint „Geschafft!“. Mit **Neues Spiel** beginnt ein neues Rätsel.

Die vorgegebenen Zahlen (schwarz, fett) lassen sich nicht ändern. Eigene Zahlen sind blau. Das Spiel merkt sich den Stand, auch wenn die Seite geschlossen wird.

## Auf den Startbildschirm legen

- **iPhone/iPad (Safari):** Teilen-Knopf → „Zum Home-Bildschirm“.
- **Android (Chrome):** Menü (drei Punkte) → „Zum Startbildschirm hinzufügen“ bzw. „App installieren“.

Danach startet Sudoku wie eine App, ohne Adressleiste. Nach dem ersten Öffnen funktioniert es auch ohne Internet.

## Betrieb

- Image: `ghcr.io/<github-account>/sudoku`, gebaut von `.github/workflows/build.yml`.
- Coolify: Ressource „Docker Compose Empty“ mit dem Inhalt von `deploy/docker-compose.coolify.yml`, Env `APP_IMAGE`, Domain auf Port 8080.
- Auto-Deploy: Repo-Variable `AUTO_DEPLOY=true`, Secrets `COOLIFY_WEBHOOK` und `COOLIFY_TOKEN`.
- Rollback: in Coolify `APP_TAG` auf einen `sha-…`-Tag setzen und neu deployen.

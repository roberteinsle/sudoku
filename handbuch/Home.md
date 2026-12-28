# Sudoku

Ein einfaches Sudoku ohne Werbung und ohne Einstellungen.

## So wird gespielt

1. Ein leeres Feld antippen. Es wird gelb mit schwarzem Rahmen.
2. Unten die passende Zahl antippen. Das Feld bleibt gewählt, eine neue Zahl ersetzt die alte.
3. Eine falsche Zahl bekommt ein rotes Feld mit weißer Ziffer. Mit **Löschen** wird das gewählte Feld wieder leer.
4. Wenn alles richtig ist, erscheint „Geschafft! Das Rätsel ist gelöst.“ Mit **Neues Spiel** beginnt ein neues Rätsel.

Eine richtige Zahl wird mit einem kurzen, leisen Klang bestätigt, ein gelöstes Rätsel mit einem kleinen Tusch. Auf dem iPhone ist nichts zu hören, solange der Stummschalter an der Seite auf lautlos steht.

**Neues Spiel** oben rechts fragt immer erst nach. Die vorgegebenen Zahlen (schwarz, fett) lassen sich nicht auswählen und nicht ändern. Eigene Zahlen sind blau. Das Spiel merkt sich den Stand, auch wenn die Seite geschlossen wird.

Mit Tastatur: Pfeiltasten wählen ein Feld, 1–9 trägt ein, Entf oder Rücktaste löscht.

Oben links unter dem Titel führt der kleine Link **Datenschutz** zur Datenschutzseite. **Zurück zum Spiel** bringt zum laufenden Rätsel zurück.

## Auf den Startbildschirm legen

- **iPhone/iPad (Safari):** Teilen-Knopf → „Zum Home-Bildschirm“.
- **Android (Chrome):** Menü (drei Punkte) → „Zum Startbildschirm hinzufügen“ bzw. „App installieren“.

Danach startet Sudoku wie eine App, ohne Adressleiste. Nach dem ersten Öffnen funktioniert es auch ohne Internet.

## Anleitung im Netz

Unter `/anleitung.html` stehen Regeln, Bedienung und häufige Fragen, auch für Suchmaschinen. Der Link dorthin steht auf der Datenschutzseite. Die Spielansicht verweist nicht darauf, damit sie schlicht bleibt.

## Betrieb

- Image: `ghcr.io/<github-account>/sudoku`, gebaut von `.github/workflows/build.yml`.
- Coolify: Ressource „Docker Compose Empty“ mit dem Inhalt von `deploy/docker-compose.coolify.yml`, Env `APP_IMAGE`, Domain auf Port 8080.
- Auto-Deploy: Repo-Variable `AUTO_DEPLOY=true`, Secrets `COOLIFY_WEBHOOK` und `COOLIFY_TOKEN`.
- Rollback: in Coolify `APP_TAG` auf einen `sha-…`-Tag setzen und neu deployen.

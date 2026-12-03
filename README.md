# Datenbanken (11B0077) – Quarto-Projekt

Lehrmaterial als Quarto-Website: 14 Vorlesungen (Folien als RevealJS, Lernskript, PDF/PPTX), 13 Übungsblätter, Ablaufplan.
Durchgängiges Beispiel: PixelWerk Studio. Aufbau nach dem Vorbild der KI-Vorlesung (Landingpage mit Kapitelkarten).

## Struktur
| Pfad | Zweck |
|---|---|
| `index.qmd` | Startseite (Hero, Karte je Vorlesung, Übungsliste) |
| `vorlesung/_vlNN-inhalt.qmd` | Inhalt der Vorlesung NN, einmal pflegen |
| `vorlesung/vlNN.qmd` · `skript/vlNN.qmd` | Folien (RevealJS) und Lernskript (lange Seite), beide binden den Inhalt ein |
| `vorlesung/bilder/` | Folien mit Diagrammen als Bild der pptx-Folie (bei Bedarf durch SVG ersetzen) |
| `vorlesung/downloads/` | Original-PPTX; die PDFs entstehen im Workflow (`tools/make_pdf.py`) |
| `uebung/ubNN.qmd`, `uebung/downloads/`, `uebung/daten/` | Aufgabenblätter, DOCX, Schema, Daten, Hilfsdateien |
| `loesungen/` | **Musterlösungen** (`ubNN.qmd`, DOCX, `sql/`), nur im Profil `lehre` gerendert |
| `plan.qmd`, `plan.csv` | Ablaufplan (14 Wochen) |
| `.github/workflows/` | `render.yml` (Pages), `sql-test.yml`, `release.yml` |
| `.devcontainer/`, `compose.yml` | Codespaces/VS Code: Quarto + PostgreSQL 16 mit Beispieldaten |
| `tools/` | `test_loesungen.sh`, `make_pdf.py`, `export_public.sh` |

## Benutzung
```bash
quarto preview                    # Studierenden-Sicht, Live-Vorschau
quarto render --profile lehre     # inkl. Musterlösungen -> _site-lehre/ (nie veröffentlichen)
docker compose up -d db           # lokale PostgreSQL mit PixelWerk-Daten (Port 5432)
python tools/make_pdf.py _site    # PDF-Downloads aus den Folien (pip install playwright; playwright install chromium)
tools/export_public.sh ../Datenbanken-public   # öffentliche Kopie ohne loesungen/
```

## Wichtig: Lösungen und Datenschutz
- Das Profil verhindert nur das *Rendern* der Lösungen. Liegt `loesungen/` in einem öffentlichen Repository, ist es im Quelltext und in der Git-Historie sichtbar.
  Deshalb: privates Repo für die Lehre und nur die Kopie aus `tools/export_public.sh` (ohne `loesungen/`) öffentlich stellen.
- Zugangsdaten gehören nicht ins Repo; `compose.yml` enthält nur ein lokales Übungspasswort.

## SQL-Test
`tools/test_loesungen.sh` führt jede SQL-Musterlösung in einer frischen Datenbank aus. Zeilen `-- erwarteter Fehler` markieren absichtliche Fehler.
Übersprungen (`tools/test_skip.txt`): Lösung 7 (Rollen/Trigger, Fehlerzahl noch nicht auf die Markierungen abgestimmt) und Lösung 12 (braucht die Erweiterung pgvector).
Nicht automatisch geprüft: MongoDB-/Neo4j-Befehle (Blatt 11/12) und der Java-Quelltext (Blatt 10).

## Bekannte Grenzen
- Folien mit Diagrammen oder Karten sind Bilder der pptx-Folien; ihr Text steht im Lernskript unter „Text der Folie“ und in den Sprechernotizen.
- `assets/hs-theme.scss` bildet das Layout der VorlageFolien.pptx nach (Annäherung). Das HS-Logo ist aus der Vorlage übernommen; vor dem Veröffentlichen prüfen.
- Im Footer steht keine Lizenzangabe; bitte nach eigener Entscheidung ergänzen.
- KI-Tutor, interaktive Widgets und zweisprachige Fassung der Referenz sind nicht enthalten.
- `site-url` und `repo-url` in `_quarto.yml` anpassen, falls das Repository anders heißt.

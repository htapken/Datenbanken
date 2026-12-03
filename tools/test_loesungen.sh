#!/usr/bin/env bash
# Führt jede SQL-Musterlösung in einer frischen Datenbank aus (Schema + Beispieldaten + ggf. Hilfsdaten des Blatts).
# "-- erwarteter Fehler" markiert absichtlich fehlerhafte Befehle: Anzahl der SQL-Fehler muss dazu passen.
# Dateien in tools/test_skip.txt (eine pro Zeile) werden übersprungen (z. B. fehlende Erweiterung pgvector).
# Benötigt einen Datenbank-Benutzer mit CREATEDB und CREATEROLE (in CI: postgres).
set -uo pipefail
fail=0
for f in loesungen/sql/uebung*_loesung.sql; do
  b=$(basename "$f")
  if grep -qx "$b" tools/test_skip.txt 2>/dev/null; then echo "skip  $b"; continue; fi
  nn=$(echo "$b" | sed -E 's/^uebung([0-9]+)_.*/\1/')
  db="pwtest_$nn"
  psql -q -d postgres -c "DROP DATABASE IF EXISTS $db" -c "CREATE DATABASE $db" >/dev/null 2>&1
  psql -q -d postgres -c "DROP ROLE IF EXISTS personal, projektleitung, analyst" >/dev/null 2>&1
  helper=$(ls uebung/daten/uebung${nn}_*.sql 2>/dev/null || true)
  err=$( cat uebung/daten/pw_schema.sql uebung/daten/pw_daten.sql $helper "$f" \
         | psql -q -d "$db" -v ON_ERROR_STOP=0 2>&1 >/dev/null | grep -c "ERROR:" )
  exp=$(grep -c "erwarteter Fehler" "$f")
  psql -q -d postgres -c "DROP DATABASE IF EXISTS $db" >/dev/null 2>&1
  psql -q -d postgres -c "DROP ROLE IF EXISTS personal, projektleitung, analyst" >/dev/null 2>&1
  if [ "$err" -eq "$exp" ]; then echo "ok    $b ($err erwartete Fehler)"; else echo "FEHLER $b: $err Fehler, erwartet $exp"; fail=1; fi
done
exit $fail

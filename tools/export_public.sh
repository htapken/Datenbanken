#!/usr/bin/env bash
# Erzeugt aus dem privaten Lehr-Repo eine öffentliche Kopie ohne Musterlösungen (benötigt nur tar).
set -euo pipefail
dst=${1:?Zielverzeichnis}
mkdir -p "$dst"
tar --exclude='./.git' --exclude='./_site*' --exclude='./.quarto' --exclude='./loesungen' \
    --exclude='./_quarto-lehre.yml' --exclude='./tools/test_loesungen.sh' --exclude='./tools/test_skip.txt' --exclude='./.github/workflows/sql-test.yml' --exclude='./.github/workflows/release.yml' -cf - . | (cd "$dst" && tar -xf -)
echo "Öffentliche Kopie in $dst (ohne loesungen/)"

#!/bin/bash
# Dvojklik: spustí simulátor ze zdrojů nativně na Apple Silicon (M1/M2/M3/M4). Bez sestavování aplikace.
cd "$(dirname "$0")"
if [ "$(uname -m)" != "arm64" ]; then echo "Tento Mac není Apple Silicon."; fi
PY=$(command -v python3)
if [ -z "$PY" ]; then osascript -e 'display dialog "Chybí Python 3. Nainstalujte jej z python.org (verze 3.11+, macOS universal2) a spusťte znovu." buttons {"OK"}'; exit 1; fi
if [ ! -d .venv ]; then
  echo "První spuštění – instaluji závislosti (arm64)…"
  "$PY" -m venv .venv && .venv/bin/pip install --quiet --upgrade pip && .venv/bin/pip install --quiet pygame numpy Pillow reportlab segno certifi
fi
exec arch -arm64 .venv/bin/python app.py "$@"

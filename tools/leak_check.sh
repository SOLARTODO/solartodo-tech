#!/usr/bin/env bash
# leak_check.sh - SOLARTODO single-brand guard.
# Usage: leak_check.sh [DIR]   (default: current directory)
# Scans HTML/MD/JS/JSON/JSON-LD/PY/YAML/TXT (and CFF/TOML/CSV/SVG/CFG/XML/INI) files under DIR,
# skipping .git, node_modules and virtualenvs. Exits 1 and prints every hit when a
# forbidden term is found; exits 0 when clean.
# The forbidden terms are assembled from pieces so this file never matches itself.
set -u
DIR="${1:-.}"
if [ ! -d "$DIR" ]; then echo "leak_check: no such directory: $DIR" >&2; exit 2; fi
T1="lang""lide"
T2=$'\u6717\u5229\u5fb7'
T3=$'\u6717\u7acb\u5fb7'
T4="L""LD-"
T5="913210840915343""14A"
PATTERN="${T1}|${T2}|${T3}|${T4}|${T5}"
HITS=$(LC_ALL=C.UTF-8 grep -rniE "$PATTERN" "$DIR" \
  --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=.venv --exclude-dir=venv \
  --exclude-dir=__pycache__ --exclude-dir=.pytest_cache \
  --include='*.html' --include='*.htm' --include='*.md' --include='*.markdown' \
  --include='*.js' --include='*.mjs' --include='*.cjs' --include='*.json' --include='*.jsonld' \
  --include='*.py' --include='*.yaml' --include='*.yml' --include='*.txt' \
  --include='*.cff' --include='*.toml' --include='*.csv' --include='*.svg' --include='*.cfg' \
  --include='*.xml' --include='*.ini' 2>/dev/null)
if [ -n "$HITS" ]; then
  echo "leak_check: FAILED - forbidden third-party brand terms found in $DIR:" >&2
  echo "$HITS"
  echo "leak_check: $(printf '%s\n' "$HITS" | wc -l) hit(s); push aborted." >&2
  exit 1
fi
echo "leak_check: OK (0 hits) in $DIR"
exit 0

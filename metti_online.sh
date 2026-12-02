#!/bin/bash
# Mette online le tre bozze della pagina Cozy per Martina (pagina protetta dalla password del team).
set -e
cd "$(dirname "$0")"
git init -q -b main 2>/dev/null || true
git config http.postBuffer 524288000
git add -A
git commit -m "Pagina Cozy: tre bozze a confronto" >/dev/null 2>&1 || true
gh repo create niccolobsoul/bsoul-cozy-bozze --public --source=. --remote=origin --push \
  --description "bSoul - Pagina Cozy, tre bozze (accesso con password)"
gh api -X POST repos/niccolobsoul/bsoul-cozy-bozze/pages \
  -f "source[branch]=main" -f "source[path]=/" --jq '.html_url'
echo "https://niccolobsoul.github.io/bsoul-cozy-bozze/"

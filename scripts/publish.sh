#!/bin/sh
# Publishes this folder to the public GitHub Pages repo (default AmauryVela/spareroll-site, branch main).
# Little Chats does the same by hand: Pages serves the repo root of main, plain HTML, no build.
# Not run automatically. Usage: scripts/publish.sh [--dry-run]
set -eu
cd "$(dirname "$0")/.."
REPO="${SPAREROLL_SITE_REPO:-AmauryVela/spareroll-site}"
python3 scripts/check.py
[ -z "$(git status --porcelain)" ] || { echo "commit your changes first"; exit 1; }
if [ "${1:-}" = "--dry-run" ]; then echo "would push main to git@github.com:$REPO.git"; exit 0; fi
# Create the repo once, public (Pages on a free plan needs public). Needs gh login.
gh repo view "$REPO" >/dev/null 2>&1 || gh repo create "$REPO" --public --description "Spare Roll website"
git remote get-url origin >/dev/null 2>&1 || git remote add origin "git@github.com:$REPO.git"
git push -u origin main
# Turn Pages on (serve main, repo root); a 409 means it is already on.
gh api -X POST "repos/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 || true
echo "Live in about a minute at https://${REPO%%/*}.github.io/${REPO##*/}/"

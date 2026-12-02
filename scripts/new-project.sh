#!/usr/bin/env bash
# Usage: scripts/new-project.sh <repo-name> <python_pkg> "<tagline>" <dest-dir>
set -euo pipefail
NAME="$1"; PKG="$2"; TAGLINE="$3"; DEST="$4"
SRC="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$DEST"
cp -R "$SRC"/. "$DEST"/
rm -rf "$DEST/scripts/new-project.sh" "$DEST/.git" "$DEST"/src/*.egg-info
mv "$DEST/src/PKG" "$DEST/src/$PKG"
grep -rl --exclude-dir=.git -e "mvp-repo-template" -e "__NAME__" -e "__PKG__" -e "__TAGLINE__" "$DEST" | while read -r f; do
  sed -i -e "s|__NAME__|$NAME|g" -e "s|mvp-repo-template|$NAME|g" -e "s|__PKG__|$PKG|g" -e "s|__TAGLINE__|$TAGLINE|g" "$f"
done
echo "Created $DEST"

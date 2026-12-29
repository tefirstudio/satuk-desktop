#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
test -z "$(git status --porcelain)"
bash scripts/verify.sh
next=$(mktemp)
trap 'rm -f "$next"' EXIT
while IFS=$'\t' read -r id old oldtree; do
  [[ $id =~ ^(core|wayland|x11|shell|session|portal|themes|qa)$ ]]
  url="https://github.com/tefirstudio/satuk-desktop-$id.git"
  git fetch --quiet --no-tags --depth=1 "$url" refs/heads/main
  revision=$(git rev-parse 'FETCH_HEAD^{commit}')
  hash=$(git rev-parse "$revision^{tree}")
  if [[ "$hash" != "$oldtree" ]]; then
    directory="components/$id"
    git rm -qr -- "$directory"
    git read-tree -u --prefix="$directory/" "$revision"
  fi
  printf '%s\t%s\t%s\n' "$id" "$revision" "$hash" >>"$next"
  if [[ "$revision" != "$old" ]]; then
    echo "Updated $id to $revision"
  fi
done <sources.tsv
cat "$next" >sources.tsv
git add sources.tsv
bash scripts/verify.sh

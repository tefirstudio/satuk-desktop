#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
test -s sources.tsv
test -s .github/workflows/sync.yml
tree=$(git write-tree)
declare -A seen=()
while IFS=$'\t' read -r id revision hash rest; do
  [[ $id =~ ^(core|wayland|x11|shell|session|portal|themes|qa)$ ]]
  [[ $revision =~ ^[0-9a-f]{40}$ && $hash =~ ^[0-9a-f]{40}$ && -z $rest ]]
  [[ ! -v "seen[$id]" ]]
  seen[$id]=1
  directory="components/$id"
  test "$(git rev-parse "$tree:$directory")" = "$hash"
  git diff --quiet -- "$directory"
  test -s "$directory/README.md"
  test -s "$directory/ACCEPTANCE.md"
  grep -Fq "https://github.com/tefirstudio/satuk-desktop-$id)" README.md
done <sources.tsv
test "${#seen[@]}" = 8
test "$(git ls-tree --name-only "$tree:components" |wc -l)" = 8
echo 'All eight component trees match the manifest.'

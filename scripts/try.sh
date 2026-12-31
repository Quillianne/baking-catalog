#!/usr/bin/env bash
# Publishes plugins of this computer in a catalogue made for the test, without
# GitHub and with a key of its own. Only what is committed counts.
#
#   scripts/try.sh <new folder> <plugin repository>...
set -euo pipefail

if [ $# -lt 2 ]; then
  sed -n '5p' "$0"
  exit 1
fi
baking=${BAKING:-baking}
root=$(cd "$(dirname "$0")/.." && pwd)
mkdir "$1"
target=$(cd "$1" && pwd)
shift

mkdir -p "$target/catalog/plugins"
mkdir -p "$target/catalog/covers"
cp "$root/revoked.json" "$target/catalog/"
"$baking" catalog key "$target/test.key" > "$target/catalog/public-keys.txt" 2> /dev/null

count=0
plugins=()
for repository in "$@"; do
  path=$(cd "$repository" && pwd)
  id=$(git -C "$path" show HEAD:baking.json | sed -n 's/^  "id": "\(.*\)",$/\1/p')
  # Git reads the local folder in place of this address.
  address="https://github.com/local/$id"
  export "GIT_CONFIG_KEY_$count=url.$path.insteadOf" "GIT_CONFIG_VALUE_$count=$address"
  count=$((count + 1))
  printf '{\n  "repository": "%s",\n  "commit": "%s"\n}\n' \
    "$address" "$(git -C "$path" rev-parse HEAD)" > "$target/catalog/plugins/$id.json"
  for cover in "$root/covers/$id".*; do
    if [ -f "$cover" ]; then cp "$cover" "$target/catalog/covers/"; fi
  done
  plugins+=("$id")
done
export GIT_CONFIG_COUNT=$count

cd "$target"
for id in "${plugins[@]}"; do
  "$baking" catalog build "$id" catalog --summary summary.md
done
BAKING_CATALOG_KEY=$(cat test.key) "$baking" catalog publish catalog --packages packages

echo
echo "Index: $target/published/index.json"
echo "Public key: $(cat catalog/public-keys.txt)"
echo "For the reviewer: $target/summary.md"

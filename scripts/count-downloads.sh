#!/usr/bin/env bash
# Adds up what GitHub counted for the packages of each plugin, for the app to show,
# as {"author.plugin": 12}. Nothing signs these numbers, and nothing depends on them.
set -euo pipefail

gh api --paginate "repos/$GITHUB_REPOSITORY/releases?per_page=100" \
  --jq '.[].assets[] | select(.name | endswith(".baking")) | {name, count: .download_count}' |
  jq --slurp --sort-keys '
    map(.id = (.name | capture("^(?<id>.+?)-[0-9]+\\.[0-9]+\\.[0-9]+").id))
    | group_by(.id)
    | map({key: .[0].id, value: (map(.count) | add)})
    | from_entries'

#!/usr/bin/env bash
# Gets the index already published, and sets INDEX to its path, or to nothing if
# there is none. Fails if it exists but cannot be read: starting again without
# it would lose every plugin.
set -euo pipefail

code=0
git ls-remote --exit-code origin refs/heads/index > /dev/null || code=$?
if [ "$code" = 0 ]; then
  git fetch --quiet --depth=1 origin refs/heads/index
  git show FETCH_HEAD:index.json > index.json
  echo "INDEX=index.json" >> "$GITHUB_ENV"
elif [ "$code" = 2 ]; then
  echo "Nothing is published yet"
  echo "INDEX=" >> "$GITHUB_ENV"
else
  exit "$code"
fi

#!/usr/bin/env bash
# Puts the packages in releases with their README, then the index in the branch `index`. In this
# order, so that the index never mentions a package that is not there. The covers go in
# the same commit as the index.
set -euo pipefail

if [ ! -f published/index.json ]; then
  echo "The index is the same"
  exit
fi

shopt -s nullglob
for file in published/packages/*.baking published/packages/*.readme.json; do
  name=$(basename "$file")
  name=${name%.baking}
  name=${name%.readme.json}
  # It exists if an earlier attempt stopped halfway, and for the README of a
  # package that was published without it.
  if ! gh release view "$name" > /dev/null 2>&1; then
    gh release create "$name" --title "$name" --latest=false \
      --notes "Built from the reviewed code. Install it from BakingCore."
  fi
  gh release upload "$name" "$file" --clobber
done

file=$(git hash-object -w published/index.json)
covers=$(for cover in published/covers/*; do
  printf '100644 blob %s\t%s\n' "$(git hash-object -w "$cover")" "$(basename "$cover")"
done | git mktree)
tree=$(printf '100644 blob %s\tindex.json\n040000 tree %s\tcovers\n' "$file" "$covers" | git mktree)
parent=()
if git ls-remote --exit-code origin refs/heads/index > /dev/null; then
  git fetch --quiet --depth=1 origin refs/heads/index
  parent=(-p "$(git rev-parse FETCH_HEAD)")
fi
export GIT_AUTHOR_NAME="github-actions[bot]"
export GIT_AUTHOR_EMAIL="41898282+github-actions[bot]@users.noreply.github.com"
export GIT_COMMITTER_NAME="$GIT_AUTHOR_NAME" GIT_COMMITTER_EMAIL="$GIT_AUTHOR_EMAIL"
commit=$(git commit-tree "$tree" "${parent[@]}" -m "Publish the index")
git push origin "$commit:refs/heads/index"

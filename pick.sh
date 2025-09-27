#!/bin/bash

set -e

PICKS="fs"
[ ! -z "$1" ] && PICKS="$1"

# Define the 'ca' function locally for use in the script
ca() {
  msg=$(git log -1 --pretty=%B)
  if [[ $msg != UPSTREAM:* ]]; then
    msg="UPSTREAM: $msg"
  fi
  git commit --amend -m "$msg"
}

cd upstream_exynos850/

while read -r commit; do
  commit=$(echo $commit | cut -f1 -d ' ')
  echo "🔧 Cherry-picking $commit"
  if git cherry-pick "$commit"; then
    echo "✅ Cherry-pick succeeded. Amending with 'UPSTREAM:' prefix..."
    ca
  else
    # Check for empty commit
    if git status | grep -q "nothing to commit"; then
      echo "⚠️ Cherry-pick resulted in an empty commit at $commit. Skipping..."
    else
      echo "❌ Cherry-pick failed at $commit. Aborting..."
      exit 1
    fi
  fi
done < ~/"$PICKS"_commits.txt

echo "🎉 All commits cherry-picked and amended successfully."

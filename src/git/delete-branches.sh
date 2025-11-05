#!/usr/bin/env bash
# Delete all local Git branches starting with a given prefix.
# Author @noxiousghost

set -e

PREFIX="${1:-}"

if [[ -z "$PREFIX" ]]; then
  echo "❌ Usage: $0 <branch-prefix>"
  echo "Example: $0 AB-"
  exit 1
fi

echo "🔍 Finding local branches starting with '$PREFIX'..."
BRANCHES=$(git branch --list "${PREFIX}*" | sed 's/^[ *]*//')

if [[ -z "$BRANCHES" ]]; then
  echo "✅ No local branches found matching '$PREFIX'"
  exit 0
fi

echo "🗑️ The following branches will be deleted:"
echo "$BRANCHES"
echo

read -p "⚠️  Are you sure you want to delete these branches? [y/N] " confirm
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
  echo "❎ Operation cancelled."
  exit 0
fi

for branch in $BRANCHES; do
  git branch -D "$branch"
done

echo "✨ Done."

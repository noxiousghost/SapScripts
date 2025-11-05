#!/usr/bin/env bash

# Smart installer for cli-scripts
# Links scripts from src/ into ~/.local/bin intelligently.
# Author @noxiousghost

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="$REPO_DIR/src"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$BIN_DIR"

echo "🔍 Scanning for scripts in: $SRC_DIR"
echo

# Remove broken symlinks first
find "$BIN_DIR" -xtype l -exec rm {} \; 2>/dev/null || true

# Counters
updated=0
skipped=0
linked=0

while IFS= read -r -d '' script; do
  name=$(basename "$script" .sh)
  target="$BIN_DIR/$name"

  chmod +x "$script"

  # Check if symlink already exists and points correctly
  if [[ -L "$target" && "$(readlink "$target")" == "$script" ]]; then
    echo "⏩ Skipped (already linked): $name"
    ((skipped++))
    continue
  fi

  # If file exists but is not a symlink, skip to avoid overwriting user files
  if [[ -e "$target" && ! -L "$target" ]]; then
    echo "⚠️  Skipped (not a symlink, file exists): $target"
    ((skipped++))
    continue
  fi

  # Create or update the symlink
  ln -sf "$script" "$target"

  if [[ -L "$target" ]]; then
    if [[ "$(readlink "$target")" == "$script" ]]; then
      echo "✅ Linked: $name"
      ((linked++))
    else
      echo "🔁 Updated link: $name"
      ((updated++))
    fi
  fi
done < <(find "$SRC_DIR" -type f -name "*.sh" -print0)

echo
echo "📊 Summary:"
echo "   ✅ Linked: $linked"
echo "   🔁 Updated: $updated"
echo "   ⏩ Skipped: $skipped"
echo
echo "✨ All done. Your scripts are now available globally!"

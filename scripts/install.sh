#!/usr/bin/env sh
# Installs the playbook into OpenCode's global config folder.
# Usage:  sh scripts/install.sh [target-folder]
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
TARGET=${1:-"$HOME/.config/opencode"}
STAMP=$(date +%Y%m%d-%H%M%S)

install_file() {
  src=$1; dst=$2
  mkdir -p "$(dirname "$dst")"
  if [ -f "$dst" ]; then
    if cmp -s "$src" "$dst"; then echo "  unchanged  $dst"; return; fi
    cp "$dst" "$dst.bak-$STAMP"; echo "  backed up  $dst -> .bak-$STAMP"
  fi
  cp "$src" "$dst"; echo "  installed  $dst"
}

echo "Installing playbook into $TARGET"
install_file "$ROOT/AGENTS.md" "$TARGET/AGENTS.md"
for f in "$ROOT"/opencode/command/*.md; do
  install_file "$f" "$TARGET/command/$(basename "$f")"
done

if [ -f "$TARGET/opencode.json" ] || [ -f "$TARGET/opencode.jsonc" ]; then
  echo "  skipped    opencode config already exists; merge opencode/opencode.jsonc by hand if needed"
else
  install_file "$ROOT/opencode/opencode.jsonc" "$TARGET/opencode.jsonc"
fi

if [ -z "${FPT_API_KEY:-}" ]; then
  echo
  echo "FPT_API_KEY is not set. Add it to your shell profile, then restart OpenCode:"
  echo '  export FPT_API_KEY="your-key"'
fi
echo "Done."

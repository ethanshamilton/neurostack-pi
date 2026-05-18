#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${PI_AGENT_DIR:-$HOME/.pi/agent}"
backup_dir="$target_dir/backups/$(date +%Y%m%d-%H%M%S)"

mkdir -p "$target_dir"

backup_if_exists() {
  local rel="$1"
  if [ -e "$target_dir/$rel" ] || [ -L "$target_dir/$rel" ]; then
    mkdir -p "$backup_dir/$(dirname "$rel")"
    cp -a "$target_dir/$rel" "$backup_dir/$rel"
  fi
}

copy_file() {
  local rel="$1"
  backup_if_exists "$rel"
  mkdir -p "$target_dir/$(dirname "$rel")"
  cp "$repo_dir/pi/agent/$rel" "$target_dir/$rel"
}

copy_file "settings.json"
copy_file "APPEND_SYSTEM.md"

mkdir -p "$target_dir/themes" "$target_dir/extensions"
for f in "$repo_dir"/pi/agent/themes/*.json; do
  [ -e "$f" ] || continue
  rel="themes/$(basename "$f")"
  backup_if_exists "$rel"
  cp "$f" "$target_dir/$rel"
done

if [ -d "$repo_dir/pi/agent/extensions" ]; then
  find "$repo_dir/pi/agent/extensions" -mindepth 1 -type f ! -name '.gitkeep' | while read -r f; do
    rel="extensions/${f#"$repo_dir/pi/agent/extensions/"}"
    backup_if_exists "$rel"
    mkdir -p "$target_dir/$(dirname "$rel")"
    cp "$f" "$target_dir/$rel"
  done
fi

backup_if_exists "mcp.json"
cp "$repo_dir/pi/agent/mcp.json.template" "$target_dir/mcp.json"

echo "Installed pi config to $target_dir"
if [ -d "$backup_dir" ]; then
  echo "Backups written to $backup_dir"
fi

echo
cat <<'EOF'
Next steps:
  - Run: pi list
  - If packages are missing, run: pi update --extensions
  - Restart pi or use /reload in an existing session.
EOF

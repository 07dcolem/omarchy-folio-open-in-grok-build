#!/usr/bin/env bash
set -euo pipefail

src_dir="$(cd "$(dirname "$0")" && pwd)/grok-build"
dest_dir="${XDG_DATA_HOME:-$HOME/.local/share}/folio/plugins/grok-build"

if [[ ! -f "$src_dir/manifest.json" || ! -f "$src_dir/open-grok" ]]; then
  echo "Missing plugin files in $src_dir" >&2
  exit 1
fi

mkdir -p "$dest_dir"
install -m 0644 "$src_dir/manifest.json" "$dest_dir/manifest.json"
install -m 0755 "$src_dir/open-grok" "$dest_dir/open-grok"
chmod 0755 "$dest_dir"
chmod go-w "$dest_dir" "$dest_dir/manifest.json" "$dest_dir/open-grok"

echo "Installed $dest_dir"
echo "Press F5 in an open Folio window, or close and reopen Folio."

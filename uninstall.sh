#!/usr/bin/env bash
set -euo pipefail

dest="${XDG_DATA_HOME:-$HOME/.local/share}/folio/plugins/grok-build"

if [[ -d "$dest" ]]; then
  rm -rf "$dest"
  echo "Removed $dest"
elif [[ -e "$dest" ]]; then
  echo "Refusing to remove non-directory $dest" >&2
  exit 1
else
  echo "Nothing to remove at $dest"
fi

echo "Press F5 in an open Folio window, or close and reopen Folio."

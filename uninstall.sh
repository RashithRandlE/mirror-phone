#!/usr/bin/env bash
set -euo pipefail

rm -f "$HOME/.local/bin/mirror-phone"
rm -f "$HOME/.local/share/applications/mirror-phone.desktop"

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
fi

if [ "${1:-}" = "--purge" ]; then
    rm -rf "${XDG_CONFIG_HOME:-$HOME/.config}/mirror-phone"
    echo "Removed Mirror Phone and its saved settings."
else
    echo "Removed Mirror Phone. (Config kept in ~/.config/mirror-phone; pass --purge to delete it.)"
fi

#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
APP_DIR="$HOME/.local/share/applications"
TARGET_BIN="$BIN_DIR/mirror-phone"
TARGET_DESKTOP="$APP_DIR/mirror-phone.desktop"

echo "Checking dependencies..."
MISSING=()
for cmd in zenity adb; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        MISSING+=("$cmd")
    fi
done

if ! command -v scrcpy >/dev/null 2>&1 && ! find "$HOME/.local/opt" -maxdepth 2 -type f -name scrcpy 2>/dev/null | grep -q .; then
    MISSING+=("scrcpy")
fi

if [ "${#MISSING[@]}" -gt 0 ]; then
    echo "Warning: missing dependencies: ${MISSING[*]}"
    echo "Install them before using Mirror Phone (see README.md)."
fi

ICON="phone"
SCRCPY_BIN="$(command -v scrcpy || find "$HOME/.local/opt" -maxdepth 2 -type f -name scrcpy 2>/dev/null | head -n 1 || true)"
if [ -n "$SCRCPY_BIN" ]; then
    SCRCPY_DIR="$(dirname "$(readlink -f "$SCRCPY_BIN")")"
    [ -f "$SCRCPY_DIR/scrcpy.png" ] && ICON="$SCRCPY_DIR/scrcpy.png"
fi

mkdir -p "$BIN_DIR" "$APP_DIR"
install -m 755 "$SCRIPT_DIR/bin/mirror-phone" "$TARGET_BIN"

sed \
    -e "s|@EXEC_PATH@|$TARGET_BIN|g" \
    -e "s|@ICON@|$ICON|g" \
    "$SCRIPT_DIR/mirror-phone.desktop.in" > "$TARGET_DESKTOP"

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APP_DIR" 2>/dev/null || true
fi

echo "Installed Mirror Phone:"
echo "  Binary:  $TARGET_BIN"
echo "  Desktop: $TARGET_DESKTOP"
echo "Open 'Mirror Phone' from your application menu to launch."

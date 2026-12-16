#!/usr/bin/env bash
set -euo pipefail

# Installs the LaunchAgent that swaps grave_accent_and_tilde <-> non_us_backslash
# with the built-in hidutil (no Karabiner). Run again to reinstall.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LABEL="local.dotfiles.keyswap"
SRC="${SCRIPT_DIR}/launchagents/${LABEL}.plist"
DST="${HOME}/Library/LaunchAgents/${LABEL}.plist"

mkdir -p "${HOME}/Library/LaunchAgents"
cp -f "${SRC}" "${DST}"

launchctl bootout "gui/$(id -u)/${LABEL}" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "${DST}"

echo "Installed ${DST}; the swap is applied now and at every login"

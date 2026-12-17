#!/bin/sh
set -e
D="$HOME/.local/share/rentledger"; mkdir -p "$D" "$HOME/.local/share/applications"
cp "$(dirname "$0")/RentLedger.html" "$(dirname "$0")/rent.png" "$D"
F="$HOME/.local/share/applications/rentledger.desktop"
printf '[Desktop Entry]\nType=Application\nName=Rent Ledger\nExec=xdg-open "%s"\nIcon=%s\n' "$D/RentLedger.html" "$D/rent.png" > "$F"
K="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
cp "$F" "$K/"; chmod +x "$K/rentledger.desktop"; gio set "$K/rentledger.desktop" metadata::trusted true 2>/dev/null || true
echo "Done."

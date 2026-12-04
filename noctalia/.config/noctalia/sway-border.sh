#!/usr/bin/env bash
# Sync the sway focused-window border to the active noctalia mode's primary.
#   dark  -> #d369af  (ef-winter primary, 5.94 contrast on dark bg)
#   light -> #4f4073  (ef-summer fg-main, 6.94 contrast on light bg)
# Swaps ONLY the border tokens (sway fields 1 & 4); text/bg/cursor are preserved.
# Idempotent: rewrites the config and reloads sway ONLY when the border actually changes.
set -euo pipefail

CFG="$HOME/.config/sway/config"

# Light-mode accent: change this one line to retune the light border color.
LIGHT_BORDER="#4f4073"
DARK_BORDER="#d369af"

sync_border() {
  local MODE BORDER cur1 cur2 tmp
  MODE="$(noctalia msg theme-mode-get 2>/dev/null || echo dark)"
  if [ "$MODE" = "light" ]; then
    BORDER="$LIGHT_BORDER"
  else
    BORDER="$DARK_BORDER"
  fi

  read -r cur1 cur2 _ < <(awk '/^client\.focused[ \t]/ {print $2, $5; exit}' "$CFG") || true

  if [ "$cur1" = "$BORDER" ] && [ "$cur2" = "$BORDER" ]; then
    return 0   # already correct — no rewrite, no reload
  fi

  tmp="$(mktemp)"
  awk -v b="$BORDER" '
    /^client\.focused[ \t]/ { $2=b; $5=b }
    { print }
  ' "$CFG" > "$tmp" && mv "$tmp" "$CFG"

  # Reload sway via IPC (safe; does not restart the compositor).
  if command -v swaymsg >/dev/null 2>&1; then
    swaymsg reload >/dev/null 2>&1 || true
  fi
}

while true; do
  sync_border || true
  sleep 5
done

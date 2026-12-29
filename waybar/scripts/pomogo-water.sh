#!/usr/bin/env bash
set -euo pipefail

kitty_target="unix:${XDG_RUNTIME_DIR:?}/pomogo-kitty"

if ! windows=$(kitty @ --to "$kitty_target" ls 2>/dev/null); then
    notify-send "Pomogo" "Relance Kitty pour activer le clic de suivi d’eau."
    exit 1
fi

window_id=$(jq -r '
    [
        .. | objects
        | select(.cmdline? != null)
        | select((.cmdline | if type == "array" then join(" ") else tostring end)
            | test("(^|/)pomogo([[:space:]]|$)"))
        | .id
    ][0] // empty
' <<<"$windows")

if [[ -z "$window_id" ]]; then
    notify-send "Pomogo" "Ouvre Pomogo dans Kitty pour enregistrer le verre d’eau."
    exit 1
fi

kitty @ --to "$kitty_target" send-text --match "id:$window_id" w

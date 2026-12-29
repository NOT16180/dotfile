#!/usr/bin/env bash
set -euo pipefail

runtime_dir=${XDG_RUNTIME_DIR:?}
kitty_target=
windows=

# Kitty appends a PID to the configured socket path when another instance
# already owns the unsuffixed name, so search both forms.
for socket_path in "$runtime_dir"/pomogo-kitty "$runtime_dir"/pomogo-kitty-*; do
    [[ -S "$socket_path" ]] || continue
    if windows=$(kitty @ --to "unix:$socket_path" ls 2>/dev/null); then
        kitty_target="unix:$socket_path"
        break
    fi
done

if [[ -z "$kitty_target" ]]; then
    kitty --listen-on="unix:$runtime_dir/pomogo-kitty" --title Pomogo pomogo
    exit $?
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

if [[ -n "$window_id" ]]; then
    pomogo toggle
else
    kitty @ --to "$kitty_target" launch --title Pomogo pomogo
fi

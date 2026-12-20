#!/bin/sh
# Run sm64coopdx as a headless server. Mods are chosen ONLY by $MODS (comma list of mod folder/file
# names), because otherwise mods enabled in one run are remembered in sm64config.txt.
set -eu
D=/data; C=$D/sm64config.txt
mkdir -p "$D/home" "$D/mods"
[ -f "$D/baserom.us.z64" ] || { echo "Put your Super Mario 64 (US) ROM at /data/baserom.us.z64"; exit 1; }
# Our join/leave logger for game-watch (prints GW_JOIN/GW_LEAVE lines).
cp -a /opt/extra-mods/. "$D/mods/"
touch "$C"
setkey() { # key value: replace or append
  if grep -q "^$1 " "$C"; then sed -i "s|^$1 .*|$1 $2|" "$C"; else echo "$1 $2" >> "$C"; fi
}
# A headless server still renders frames: cap it or it pins a CPU core.
setkey vsync false; setkey framerate_mode 1; setkey frame_limit 30
setkey coop_player_name "$HOST_NAME"; setkey amount_of_players "$PLAYERS"; setkey coop_host_port "$PORT"
# CONFIG: extra "key value" lines (newline or ';' separated), e.g. "coop_player_interaction 2;coop_stay_in_level_after_star 1"
printf '%s\n' "$CONFIG" | tr ';' '\n' | while read -r k v; do [ -n "$k" ] && setkey "$k" "$v"; done
sed -i '/^enable-mod:/d' "$C"
set --
for m in $(printf '%s' "$MODS" | tr ',' ' ') pyrolan-gamewatch.lua; do set -- "$@" --enable-mod "$m"; done
# shellcheck disable=SC2086  # EXTRA_ARGS is word-split on purpose
exec ./sm64coopdx --headless --server "$PORT" --savepath "$D" --configfile "$C" --skip-update-check --no-discord \
  --hide-loading-screen --skip-intro --playercount "$PLAYERS" --disable-mods "$@" $EXTRA_ARGS

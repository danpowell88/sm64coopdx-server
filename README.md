# sm64coopdx-server

Headless [sm64coopdx](https://github.com/coop-deluxe/sm64coopdx) (v1.5.1) server, built by GitHub Actions to `ghcr.io/danpowell88/sm64coopdx-server:latest`.
**No ROM is included**: mount a volume at `/data` containing your own `baserom.us.z64`.

| Env | Default | |
|---|---|---|
| PORT | 7777 | UDP, direct connect (no password; use CoopNet in a client for private lobbies) |
| PLAYERS | 16 | includes the server's own slot |
| MODS | | comma list of bundled mods, e.g. `arena`, `hide-and-seek.lua`, `star-road`, `sm74`, `day-night-cycle` |
| HOST_NAME | PyroLAN | the server player's name |
| CONFIG | | extra `key value` lines for sm64config.txt, `;` separated |
| EXTRA_ARGS | | appended to the command line |

The entrypoint always forces `vsync false / framerate_mode 1 / frame_limit 30` (otherwise the headless server pins a CPU core)
and passes `--disable-mods` so only `$MODS` are loaded. `cheats.lua` is removed from the image.
`mods/pyrolan-gamewatch.lua` prints `GW_JOIN name` / `GW_LEAVE name` to stdout for monitoring. Run with a TTY (`-t`) to get log output.

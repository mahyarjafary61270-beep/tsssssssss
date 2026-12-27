#!/bin/sh
set -e
: "${TS_ADDRESS:?set TS_ADDRESS in Railway Variables}"
: "${ADMIN_UID:?set ADMIN_UID in Railway Variables}"
D=${DATA_DIR:-/data}
mkdir -p "$D/bots/default" "$D/plugins"
cp "${APP_DIR:-/app}/Sc.cs" "$D/plugins/Sc.cs"
cd "$D"

cat > ts3audiobot.toml <<CFG
[configs]
send_stats = false
[web]
hosts = ["*"]
port = ${PORT:-58913}
[web.interface]
path = "${APP_DIR:-/app}/WebInterface"
CFG

cat > rights.toml <<CFG
"+" = ["cmd.help.*", "cmd.pm", "cmd.song", "cmd.play", "cmd.sc", "cmd.pause", "cmd.stop", "cmd.next", "cmd.previous", "cmd.volume", "cmd.list.list", "cmd.list.show", "cmd.list.play"]

[[rule]]
useruid = ["$ADMIN_UID"]
"+" = "*"
CFG

# created once, so the bot keeps its identity
[ -f bots/default/bot.toml ] || cat > bots/default/bot.toml <<CFG
run = true
[connect]
address = "$TS_ADDRESS"
name = "${BOT_NAME:-MusicBot}"
channel = "${TS_CHANNEL:-}"
server_password = { pw = "${TS_PASSWORD:-}" }
[events]
onconnect = "!plugin load 0"
CFG

exec "${APP_DIR:-/app}/TS3AudioBot" --non-interactive

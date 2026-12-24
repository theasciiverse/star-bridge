#!/bin/sh
# Records the 100x30 catalog preview, asciiverse/star-bridge.cast
# (hub/RECORDING.md): Picket Duty as captain, seed 5, won in 31 ticks, played
# by asciiverse/drive.py. asciinema records a tmux pane (own socket, no status
# line, no user config) that drive.py types into. Needs asciinema 3 and tmux.
#   asciiverse/record-preview.sh out/starbridge [out.cast] [seed]
set -eu
binary=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
here=$(cd "$(dirname "$0")" && pwd)
out=${2:-$here/star-bridge.cast}
seed=${3:-5}
home=$(mktemp -d)
sock=avrec$$
trap 'tmux -L $sock kill-server 2>/dev/null; rm -rf "$home"' EXIT
mkdir "$home/bin" && cp "$binary" "$home/bin/starbridge"
cd "$home"  # nothing in the recording names a local path
export HOME="$home" XDG_STATE_HOME="$home/state" PATH="$home/bin:$PATH" \
  USER=player LOGNAME=player TERM=xterm-256color COLORTERM=truecolor LANG=C.UTF-8
tmux -L "$sock" -f /dev/null new-session -d -s rec -x 100 -y 30 \
  "starbridge --role captain --seed $seed" \; set -g status off \; \
  set -g escape-time 0 \; set -ga terminal-overrides ",*:Tc"
(python3 -I "$here/drive.py" "$sock" rec
 tmux -L "$sock" kill-server) &
drive=$!
asciinema rec --headless --overwrite -q --window-size 100x30 --idle-time-limit 2 \
  --capture-env "TERM,COLORTERM,LANG" --title "Star Bridge" \
  --command "tmux -L $sock attach -t rec" "$out" || true
wait "$drive" || true

#!/usr/bin/env bash
# urlview COMMAND handler: open the selected URL, then close this popup pane.
url="$1"

nohup wslview "$url" >/dev/null 2>&1 &
disown

[ -n "$TMUX_PANE" ] && tmux kill-pane -t "$TMUX_PANE"

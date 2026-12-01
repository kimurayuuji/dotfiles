#!/usr/bin/env bash
# fzf incremental search over the "prefix" key table. This script itself
# runs inside a tmux popup attached to the client that opened it, so a
# selected binding's command can just be executed directly via `tmux` --
# it resolves "current pane"/"current window" exactly as if the real key
# had been pressed, with no extra targeting needed.
set -euo pipefail

selected_line="$(
  tmux list-keys -T prefix \
    | grep -v -- '-T prefix ? ' \
    | sed -E 's/^bind-key +(-r +)?-T +prefix +(\S+) +(.*)$/\2\t\3/' \
    | awk -F'\t' '{printf "%-10s\t%s\n", $1, $2}' \
    | fzf --delimiter='\t' --prompt='prefix> '
)"

[ -z "$selected_line" ] && exit 0

eval "tmux ${selected_line#*$'\t'}"

#!/bin/sh
# Claude Code hook: flag this pane's tmux window. Usage: tmux-alert.sh ask|done
# Colors live in tmux.conf: ask = orange, done = teal.
[ -n "$TMUX_PANE" ] || exit 0

# an unseen "ask" from another pane in the window is not downgraded to "done"
seen=$(tmux display-message -p -t "$TMUX_PANE" '#{window_bell_flag}#{@alert}' 2>/dev/null)
[ "$1" = done ] && [ "$seen" = 1ask ] || tmux set -w -t "$TMUX_PANE" @alert "$1" 2>/dev/null

tty=$(tmux display-message -p -t "$TMUX_PANE" '#{pane_tty}' 2>/dev/null)
[ -w "$tty" ] && printf '\a' > "$tty"
exit 0

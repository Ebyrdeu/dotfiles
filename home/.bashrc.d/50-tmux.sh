readonly TMUX_SESSION="0"
readonly TMUX_START_DIRECTORY="$HOME/code"

create_default_tmux_session() {
    tmux new-session -d -s "$TMUX_SESSION" -c "$TMUX_START_DIRECTORY"
    tmux new-window -t "$TMUX_SESSION" -c "$TMUX_START_DIRECTORY"
    tmux select-window -t "$TMUX_SESSION:^"
}

if command -v tmux &>/dev/null && [[ -z "${TMUX:-}" && $- == *i* ]]; then
    if ! tmux has-session -t "$TMUX_SESSION" 2>/dev/null; then
        create_default_tmux_session
    fi
    tmux attach-session -t "$TMUX_SESSION"
fi

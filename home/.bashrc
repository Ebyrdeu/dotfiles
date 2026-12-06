if [[ -f /etc/bashrc ]]; then
    source /etc/bashrc
fi

case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) PATH="$HOME/.local/bin:$HOME/bin:$PATH" ;;
esac
export PATH

for rc_file in "$HOME"/.bashrc.d/*.sh; do
    if [[ -f "$rc_file" ]]; then
        source "$rc_file"
    fi
done
unset rc_file

export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
export GPG_TTY=$(tty)

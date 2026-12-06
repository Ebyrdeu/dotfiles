readonly BIN_SOURCE_DIR="$DOTFILES_DIR/bin"
readonly BIN_TARGET_DIR="/usr/local/bin"

is_linked_to() {
    local expected_source=$1 link_path=$2
    [[ -L "$link_path" && "$(readlink "$link_path")" == "$expected_source" ]]
}

link_bin_scripts() {
    local script name link_path newly_linked=0

    log_info "Making scripts from $BIN_SOURCE_DIR available as commands in $BIN_TARGET_DIR"
    run sudo mkdir -p "$BIN_TARGET_DIR"

    for script in "$BIN_SOURCE_DIR"/*; do
        name="$(basename "$script")"
        link_path="$BIN_TARGET_DIR/$name"
        chmod +x "$script"

        if is_linked_to "$script" "$link_path"; then
            log_info "$name is already linked"
            continue
        fi

        run sudo ln -sf "$script" "$link_path"
        newly_linked=$((newly_linked + 1))
    done

    log_ok "$newly_linked new script(s) linked"
}

readonly CLI_PACKAGES=(
    neovim
    tldr
    tmux
    xxd
)

install_cli_packages() {
    install_packages "${CLI_PACKAGES[@]}"

    log_info "Downloading tldr pages"
    if ! run tldr --update; then
        log_warn "Could not update the tldr cache, run 'tldr --update' later"
    fi

    log_ok "Command-line tools installed"
}

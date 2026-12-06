require_fedora() {
    if [[ ! -f /etc/fedora-release ]]; then
        log_error "This script only supports Fedora Linux"
        exit 1
    fi
}

require_regular_user() {
    if [[ $EUID -eq 0 ]]; then
        log_error "Run this as your normal user, not as root (sudo is used when needed)"
        exit 1
    fi
}

is_wsl() {
    [[ -n "${WSL_DISTRO_NAME:-}" ]]
}

require_wsl() {
    if ! is_wsl; then
        log_error "This command only works inside WSL"
        exit 1
    fi
}

require_command() {
    if ! command -v "$1" >/dev/null 2>&1; then
        log_error "Required command '$1' is not installed"
        exit 1
    fi
}

first_available() {
    local candidate
    for candidate in "$@"; do
        if command -v "$candidate" >/dev/null 2>&1; then
            echo "$candidate"
            return 0
        fi
    done
    log_error "None of these commands is installed: $*"
    return 1
}

install_packages() {
    run sudo dnf install -y "$@"
}

install_system_file() {
    local path_under_root=$1
    run sudo install -D -m 644 "$DOTFILES_DIR/system/$path_under_root" "/$path_under_root"
}

keep_sudo_alive() {
    run sudo -v
    while kill -0 "$$" 2>/dev/null; do
        sudo -n true
        sleep 60
    done &
    SUDO_KEEPALIVE_PID=$!
}

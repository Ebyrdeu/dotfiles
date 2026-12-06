#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly DOTFILES_DIR

source "$DOTFILES_DIR/lib/ui.sh"
source "$DOTFILES_DIR/lib/system.sh"

for step_file in "$DOTFILES_DIR"/steps/*.sh; do
    source "$step_file"
done

readonly INSTALL_STEPS=(
    "link_dotfiles|Link dotfiles into your home directory with GNU Stow"
    "create_gitconfig|Create ~/.gitconfig from a template, asking for your name, email and GitHub username"
    "prepare_system|Enable RPM Fusion and upgrade installed packages"
    "install_devel_packages|Install compilers, build tools and -devel libraries"
    "install_cli_packages|Install command-line tools: neovim, tmux, tldr, xxd"
    "link_bin_scripts|Make helper scripts from bin/ available in /usr/local/bin"
    "install_toolchains|Install Node, Go and Rust with mise, Java, Maven and Gradle with SDKMAN"
    "install_docker|Install Docker Engine and configure its logs, DNS and boot behavior"
    "create_code_directory|Create the ~/code directory"
    "clean_package_cache|Remove unused packages and clear the dnf cache"
)

CURRENT_STEP_TITLE="startup"
SUDO_KEEPALIVE_PID=""

finish() {
    local exit_code=$?
    if [[ -n "$SUDO_KEEPALIVE_PID" ]]; then
        kill "$SUDO_KEEPALIVE_PID" 2>/dev/null || true
    fi
    if [[ $exit_code -ne 0 ]]; then
        log_error "Failed during: $CURRENT_STEP_TITLE (exit code $exit_code)"
        log_error "Fix the problem and run ./install.sh again, finished steps are safe to repeat"
    fi
}
trap finish EXIT

print_plan() {
    local position=1 entry
    log_title "Fedora CLI setup"
    log_info "Dotfiles directory: $DOTFILES_DIR"
    log_info "Running as: $(id -un)"
    log_info "Steps, in order:"
    for entry in "${INSTALL_STEPS[@]}"; do
        printf '    %d. %s\n' "$position" "${entry#*|}"
        position=$((position + 1))
    done
    echo
    log_info "sudo asks for your password once now and is kept alive until the end"
}

run_steps() {
    local total=${#INSTALL_STEPS[@]} position=1 entry started_at
    for entry in "${INSTALL_STEPS[@]}"; do
        CURRENT_STEP_TITLE="${entry#*|}"
        started_at=$SECONDS
        log_step "$position" "$total" "$CURRENT_STEP_TITLE"
        "${entry%%|*}"
        log_info "Finished in $((SECONDS - started_at))s"
        position=$((position + 1))
    done
}

list_helper_commands() {
    find "$DOTFILES_DIR/bin" -type f -printf '%f\n' | sort | paste -sd' ' -
}

print_next_steps() {
    echo
    log_title "Setup complete"
    log_info "Open a new shell or run: exec bash -l"
    log_info "Docker group changes need a fresh login, in WSL run 'wsl --terminate <distro>' from Windows"
    log_info "Create SSH and GPG keys with: ssh-gpg-setup"
    log_info "Helper commands now available: $(list_helper_commands)"
}

main() {
    require_fedora
    require_regular_user
    print_plan
    keep_sudo_alive
    run_steps
    print_next_steps
}

main

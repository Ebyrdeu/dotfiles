readonly GITCONFIG_PATH="$HOME/.gitconfig"
readonly GITCONFIG_TEMPLATE="$DOTFILES_DIR/templates/gitconfig"

ask_until_answered() {
    local question=$1 answer=""
    while [[ -z "$answer" ]]; do
        read -rp "  $question: " answer || return 1
    done
    echo "$answer"
}

detach_gitconfig_from_repository() {
    if [[ ! -L "$GITCONFIG_PATH" ]]; then
        return
    fi

    if [[ -e "$GITCONFIG_PATH" ]]; then
        log_warn "$GITCONFIG_PATH was a symlink into the repository, replacing it with a regular file"
        cp --remove-destination "$(readlink -f "$GITCONFIG_PATH")" "$GITCONFIG_PATH"
    else
        rm "$GITCONFIG_PATH"
    fi
}

create_gitconfig() {
    local staging_file full_name email github_user

    detach_gitconfig_from_repository

    if [[ -f "$GITCONFIG_PATH" ]]; then
        log_info "$GITCONFIG_PATH already exists, leaving it untouched"
        return
    fi

    if ! command -v git >/dev/null 2>&1; then
        install_packages git
    fi

    log_info "Creating $GITCONFIG_PATH from $GITCONFIG_TEMPLATE"
    log_info "Your answers are stored only in $GITCONFIG_PATH, never in the repository"
    full_name="$(ask_until_answered "Full name for commits")"
    email="$(ask_until_answered "Email for commits")"
    github_user="$(ask_until_answered "GitHub username")"

    staging_file="$(mktemp)"
    cp "$GITCONFIG_TEMPLATE" "$staging_file"
    git config --file "$staging_file" user.name "$full_name"
    git config --file "$staging_file" user.email "$email"
    git config --file "$staging_file" github.user "$github_user"
    install -m 644 "$staging_file" "$GITCONFIG_PATH"
    rm -f "$staging_file"

    log_ok "Git identity saved for $full_name <$email>"
    log_info "Commit signing is off until you run ssh-gpg-setup, which adds your signing key"
}

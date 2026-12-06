readonly HOME_PACKAGE_DIR="$DOTFILES_DIR/home"
readonly BACKUP_SUFFIX=".pre-dotfiles"
readonly DIRECTORIES_SHARED_WITH_OTHER_APPS=(.config)

list_files_in_home_package() {
    find "$HOME_PACKAGE_DIR" -type f -printf '%P\n'
}

back_up_conflicting_files() {
    local relative_path target package_file
    while IFS= read -r relative_path; do
        target="$HOME/$relative_path"
        package_file="$HOME_PACKAGE_DIR/$relative_path"
        if [[ -f "$target" && ! -L "$target" && ! "$target" -ef "$package_file" ]]; then
            log_warn "Existing file moved aside: $target -> $target$BACKUP_SUFFIX"
            mv "$target" "$target$BACKUP_SUFFIX"
        fi
    done < <(list_files_in_home_package)
}

create_directories_shared_with_other_apps() {
    local directory
    log_info "Creating real directories first so stow links inside them instead of replacing them"
    for directory in "${DIRECTORIES_SHARED_WITH_OTHER_APPS[@]}"; do
        run mkdir -p "$HOME/$directory"
    done
}

link_dotfiles() {
    log_info "Linking everything in $HOME_PACKAGE_DIR into $HOME"

    if ! command -v stow >/dev/null 2>&1; then
        install_packages stow
    fi

    create_directories_shared_with_other_apps
    back_up_conflicting_files
    run stow --dir="$DOTFILES_DIR" --target="$HOME" --restow home
    log_ok "Dotfiles are linked"
}

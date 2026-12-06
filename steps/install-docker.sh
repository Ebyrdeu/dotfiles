readonly DOCKER_REPOSITORY_FILE_URL="https://download.docker.com/linux/fedora/docker-ce.repo"

readonly DOCKER_PACKAGES=(
    docker-ce
    docker-ce-cli
    containerd.io
    docker-buildx-plugin
    docker-compose-plugin
)

readonly DOCKER_SYSTEM_FILES=(
    etc/docker/daemon.json
    etc/systemd/resolved.conf.d/20-docker-dns.conf
    etc/systemd/system/docker.service.d/no-block-boot.conf
)

install_docker_engine() {
    if rpm -q docker-ce &>/dev/null; then
        log_info "Docker Engine is already installed"
        return
    fi

    run sudo dnf config-manager addrepo --overwrite --from-repofile "$DOCKER_REPOSITORY_FILE_URL"
    install_packages "${DOCKER_PACKAGES[@]}"
}

install_docker_configuration() {
    local file
    log_info "Installing Docker log, DNS and boot settings from $DOTFILES_DIR/system"
    for file in "${DOCKER_SYSTEM_FILES[@]}"; do
        install_system_file "$file"
    done
}

allow_current_user_to_use_docker() {
    local user_name
    user_name="$(id -un)"

    if id -nG "$user_name" | grep -qw docker; then
        log_info "$user_name is already in the docker group"
        return
    fi

    run sudo usermod -aG docker "$user_name"
    log_warn "$user_name was added to the docker group, log out and back in for it to apply"
}

start_docker() {
    run sudo systemctl restart systemd-resolved
    run sudo systemctl daemon-reload
    run sudo systemctl enable --now docker
}

install_docker() {
    install_docker_engine
    install_docker_configuration
    allow_current_user_to_use_docker
    start_docker
    log_ok "$(docker --version 2>/dev/null || echo 'Docker installed')"
}

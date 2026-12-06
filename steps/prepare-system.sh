enable_rpm_fusion() {
    local fedora_version
    fedora_version="$(rpm -E %fedora)"
    log_info "Enabling RPM Fusion free and nonfree repositories for Fedora $fedora_version"
    run sudo dnf install -y \
        "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$fedora_version.noarch.rpm" \
        "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$fedora_version.noarch.rpm"
}

upgrade_installed_packages() {
    log_info "Upgrading everything that is already installed"
    run sudo dnf upgrade --refresh -y
}

prepare_system() {
    enable_rpm_fusion
    upgrade_installed_packages
    install_packages rpmfusion-free-release-tainted rpmfusion-nonfree-release-tainted dnf5-plugins
    log_ok "Repositories enabled and system up to date"
}

clean_package_cache() {
    run sudo dnf autoremove -y
    run sudo dnf clean all
    log_ok "Unused packages removed and dnf cache cleared"
}

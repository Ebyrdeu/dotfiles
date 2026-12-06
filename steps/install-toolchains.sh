export SDKMAN_DIR="$HOME/.sdkman"

readonly MISE_TOOLS=(
    npm@latest
    pnpm@latest
    node@latest
    go@latest
    rust@latest
)

readonly SDKMAN_PREREQUISITES=(
    unzip
    zip
)

readonly SDKMAN_BUILD_TOOLS=(
    maven
    gradle
)

readonly JDK_VERSIONS=(
    25.0.2-graalce
)

install_mise() {
    if command -v mise >/dev/null 2>&1; then
        log_info "mise is already installed"
        return
    fi

    run sudo dnf copr enable -y jdxcode/mise
    install_packages mise
}

install_mise_tools() {
    local tool
    for tool in "${MISE_TOOLS[@]}"; do
        log_info "Setting up $tool globally"
        run mise use --global "$tool"
    done
}

disable_go_telemetry() {
    log_info "Turning Go telemetry off"
    run mise exec go -- go telemetry off
}

print_tool_version() {
    local label=$1
    shift
    local version
    if ! version="$(mise exec -- "$@" 2>/dev/null | head -n 1)" || [[ -z "$version" ]]; then
        version="not available"
    fi
    printf '    %-6s %s\n' "$label" "$version"
}

print_mise_tool_versions() {
    log_info "Installed versions:"
    print_tool_version node node -v
    print_tool_version npm npm -v
    print_tool_version pnpm pnpm -v
    print_tool_version go go version
    print_tool_version cargo cargo --version
}

install_sdkman() {
    if [[ -d "$SDKMAN_DIR" ]]; then
        log_info "SDKMAN is already installed"
        return
    fi

    install_packages "${SDKMAN_PREREQUISITES[@]}"
    log_command "curl -fsSL https://get.sdkman.io?rcupdate=false | bash"
    curl -fsSL "https://get.sdkman.io?rcupdate=false" | bash
}

load_sdkman() {
    set +u
    source "$SDKMAN_DIR/bin/sdkman-init.sh"
    set -u
}

sdk_install() {
    set +u
    sdk install "$@"
    set -u
}

install_sdkman_candidate() {
    local candidate=$1
    if [[ -d "$SDKMAN_DIR/candidates/$candidate/current" ]]; then
        log_info "$candidate is already installed"
        return
    fi

    log_info "Installing $candidate with SDKMAN"
    sdk_install "$candidate"
}

install_jdk() {
    local version=$1
    if [[ -d "$SDKMAN_DIR/candidates/java/$version" ]]; then
        log_info "JDK $version is already installed"
        return
    fi

    log_info "Installing JDK $version with SDKMAN"
    sdk_install java "$version"
}

install_toolchains() {
    local candidate jdk_version

    install_mise
    install_mise_tools
    disable_go_telemetry
    print_mise_tool_versions

    install_sdkman
    load_sdkman
    for candidate in "${SDKMAN_BUILD_TOOLS[@]}"; do
        install_sdkman_candidate "$candidate"
    done
    for jdk_version in "${JDK_VERSIONS[@]}"; do
        install_jdk "$jdk_version"
    done

    log_ok "mise manages Node, Go and Rust; SDKMAN manages Java, Maven and Gradle"
}

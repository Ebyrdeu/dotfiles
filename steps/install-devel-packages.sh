readonly DEVEL_PACKAGE_GROUPS=(
    @c-development
    @development-libs
    @development-tools
)

readonly DEVEL_COMPILERS_AND_BUILD_TOOLS=(
    clang
    clang-tools-extra
    cmake
    lld
    llvm
    meson
    nasm
)

readonly DEVEL_UTILITIES=(
    mame-tools
    nodejs-bash-language-server
)

readonly DEVEL_MEDIA_LIBRARIES=(
    fdk-aac-devel
    lame-devel
    libdovi-devel
    mpv-devel
    mpv-libs
    twolame-devel
    vlc-devel
    x264-devel
)

readonly DEVEL_GRAPHICS_LIBRARIES=(
    glslang-devel
    libshaderc-devel
    SDL2-devel
    SDL2_image-devel
    SDL2_mixer-devel
    SDL2_net-devel
    SDL2_sound-devel
    spirv-headers-devel
    spirv-tools-devel
    vulkan-headers
    vulkan-loader-devel
)

readonly DEVEL_TEXT_AND_COLOR_LIBRARIES=(
    fontconfig-devel
    freetype-devel
    fribidi-devel
    lcms2-devel
)

readonly DEVEL_UI_TOOLKIT_LIBRARIES=(
    libXt-devel
    qt6-qtbase-devel
    qt6-qtsvg-devel
    webkit2gtk4.1-devel
)

readonly DEVEL_SYSTEM_LIBRARIES=(
    json-c-devel
    json-devel
    libffi-devel
    libunwind-devel
    libzip-devel
    mysql-devel
    openssl-devel
    sqlite-devel
    xxhash-devel
    xz-devel
)

install_devel_packages() {
    local packages=(
        "${DEVEL_PACKAGE_GROUPS[@]}"
        "${DEVEL_COMPILERS_AND_BUILD_TOOLS[@]}"
        "${DEVEL_UTILITIES[@]}"
        "${DEVEL_MEDIA_LIBRARIES[@]}"
        "${DEVEL_GRAPHICS_LIBRARIES[@]}"
        "${DEVEL_TEXT_AND_COLOR_LIBRARIES[@]}"
        "${DEVEL_UI_TOOLKIT_LIBRARIES[@]}"
        "${DEVEL_SYSTEM_LIBRARIES[@]}"
    )

    log_info "${#packages[@]} packages: compilers, build tools and -devel libraries"
    install_packages "${packages[@]}"
    log_ok "Development packages installed"
}

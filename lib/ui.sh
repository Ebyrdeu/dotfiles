if [[ -t 1 ]]; then
    COLOR_RESET=$'\033[0m'
    COLOR_BOLD=$'\033[1m'
    COLOR_RED=$'\033[31m'
    COLOR_GREEN=$'\033[32m'
    COLOR_YELLOW=$'\033[33m'
    COLOR_BLUE=$'\033[34m'
    COLOR_CYAN=$'\033[36m'
    COLOR_GREY=$'\033[90m'
else
    COLOR_RESET='' COLOR_BOLD='' COLOR_RED='' COLOR_GREEN=''
    COLOR_YELLOW='' COLOR_BLUE='' COLOR_CYAN='' COLOR_GREY=''
fi

readonly SEPARATOR_WIDTH=64

repeat_character() {
    local character=$1 count=$2
    printf '%*s' "$count" '' | tr ' ' "$character"
}

print_separator() {
    printf '%s%s%s\n' "$COLOR_GREY" "$(repeat_character - "$SEPARATOR_WIDTH")" "$COLOR_RESET"
}

log_title() {
    print_separator
    printf '%s%s%s\n' "$COLOR_BOLD" "$*" "$COLOR_RESET"
    print_separator
}

log_step() {
    local number=$1 total=$2 title=$3
    printf '\n%s%s[%s/%s] %s%s\n' "$COLOR_BOLD" "$COLOR_CYAN" "$number" "$total" "$title" "$COLOR_RESET"
}

log_info() {
    printf '  %s*%s %s\n' "$COLOR_CYAN" "$COLOR_RESET" "$*"
}

log_ok() {
    printf '  %sOK%s %s\n' "$COLOR_GREEN" "$COLOR_RESET" "$*"
}

log_warn() {
    printf '  %sWARN%s %s\n' "$COLOR_YELLOW" "$COLOR_RESET" "$*"
}

log_error() {
    printf '  %sERROR%s %s\n' "$COLOR_RED" "$COLOR_RESET" "$*" >&2
}

log_command() {
    printf '  %s$ %s%s\n' "$COLOR_GREY" "$*" "$COLOR_RESET"
}

run() {
    log_command "$*"
    "$@"
}

confirm() {
    local question=$1 default_answer=${2:-n} hint reply
    if [[ $default_answer == y ]]; then
        hint='[Y/n]'
    else
        hint='[y/N]'
    fi
    read -rp "$question $hint: " reply
    reply=${reply:-$default_answer}
    [[ $reply =~ ^[Yy] ]]
}

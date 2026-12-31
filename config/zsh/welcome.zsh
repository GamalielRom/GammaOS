# GammaOS — Genesis
# Module: Initialization
# Profile: DEV

# Only execute in interactive Ghostty sessions
if [[ ! -o interactive || "$TERM_PROGRAM" != "ghostty" ]]; then
    return 0
fi

# Prevent duplicate initialization in the same session
if [[ -n "$GAMMAOS_WELCOME_SHOWN" ]]; then
    return 0
fi

GAMMAOS_WELCOME_SHOWN=1

gammaos_welcome() {
    local green=$'\e[38;2;0;245;160m'
    local purple=$'\e[38;2;182;108;255m'
    local amber=$'\e[38;2;255;191;71m'
    local reset=$'\e[0m'

    printf "\n${green}GAMMA${purple}OS${reset} // INITIALIZATION\n\n"

    printf "${green}[ OK ]${reset} Shell environment\n"

    if command -v starship >/dev/null 2>&1 &&
       [[ -r "${STARSHIP_CONFIG:-$HOME/.config/starship.toml}" ]]; then
        printf "${green}[ OK ]${reset} Starship configuration\n"
    else
        printf "${amber}[ WARN ]${reset} Starship configuration unavailable\n"
    fi

    if command -v fastfetch >/dev/null 2>&1 &&
       [[ -r "$HOME/.config/fastfetch/config.jsonc" ]] &&
       [[ -r "$HOME/.config/fastfetch/gammaos-unicode.txt" ]]; then

        printf "${green}[ OK ]${reset} Telemetry module available\n\n"

        if ! fastfetch --show-errors true; then
            printf "${amber}[ WARN ]${reset} Telemetry execution failed\n"
        fi
    else
        printf "${amber}[ WARN ]${reset} Telemetry module unavailable\n"
    fi

    printf "\n${purple}Welcome back, %s.${reset}\n\n" "${GAMMAOS_USER:-$USER}"
}

gammaos_welcome
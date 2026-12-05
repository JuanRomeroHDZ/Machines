# Funciones adicionales para Bash.
if ! command -v md >/dev/null 2>&1 && command -v glow >/dev/null 2>&1; then
    md() {
        if [[ -t 1 && $# -gt 0 ]] && command -v less >/dev/null 2>&1; then
            PAGER='less -R' command glow --pager "$@"
        else
            command glow "$@"
        fi
    }
fi

# Complementar opciones sin perder los hosts precargados por Bash.
if [[ -r "$HOME/.config/bash/complete-preloaded.bash" ]]; then
    source "$HOME/.config/bash/complete-preloaded.bash"
fi

# En Konsole, cat ofrece las opciones y el resaltado de batcat.
if [[ -n ${KONSOLE_VERSION-} ]] && command -v batcat >/dev/null 2>&1; then
    alias cat=batcat
fi

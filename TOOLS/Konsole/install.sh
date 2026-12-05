#!/usr/bin/env bash
set -euo pipefail
source_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
backup_dir="$HOME/.local/state/konsole-migration-backups/$(date +%Y%m%d-%H%M%S)-$$"
if [[ ${1-} != --no-packages ]]; then
    if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update
        sudo apt-get install -y konsole bash-completion bat fonts-hack
    else
        printf '%s\n' 'Instala Konsole, bash-completion, bat y la fuente Hack con el gestor de tu distribución.' >&2
        exit 1
    fi
fi
mkdir -p "$backup_dir"
install_file() {
    local source=$1 relative=$2 target="$HOME/$2"
    if [[ -e $target || -L $target ]]; then
        mkdir -p "$backup_dir/$(dirname -- "$relative")"
        cp -a -- "$target" "$backup_dir/$relative"
    fi
    mkdir -p "$(dirname -- "$target")"
    install -m 644 -- "$source" "$target"
}
install_file "$source_dir/config/konsolerc" .config/konsolerc
for file in "$source_dir/share/konsole/"*; do
    install_file "$file" ".local/share/konsole/${file##*/}"
done
for file in "$source_dir/config/bash/"*; do
    install_file "$file" ".config/bash/${file##*/}"
done
for file in "$source_dir/share/bash-completion/completions/"*; do
    install_file "$file" ".local/share/bash-completion/completions/${file##*/}"
done
bashrc="$HOME/.bashrc"
if [[ -e $bashrc ]]; then cp -a -- "$bashrc" "$backup_dir/bashrc"; fi
if ! grep -Fq 'source "$HOME/.config/bash/konsole-extra.bash"' "$bashrc" 2>/dev/null; then
    printf '\n# Configuración adicional de Konsole\nif [ -r "$HOME/.config/bash/konsole-extra.bash" ]; then\n    source "$HOME/.config/bash/konsole-extra.bash"\nfi\n' >> "$bashrc"
fi
printf 'Instalación terminada. Respaldo: %s\nAbre una pestaña nueva de Konsole.\n' "$backup_dir"

# Añade opciones conservando el completado de hosts que Bash precarga.
declare -gA _parrot_extra_host_functions
_parrot_extra_host_completion() {
    local tool=${1##*/}
    if [[ $2 == -* || ( $tool == dig && $2 == +* ) ]]; then
        "${_parrot_extra_host_functions[$tool]}" "$@"
    elif [[ -z $2 ]]; then
        _comp_complete_known_hosts "$@"
        local -a hosts=("${COMPREPLY[@]}")
        "${_parrot_extra_host_functions[$tool]}" "$@"
        COMPREPLY+=("${hosts[@]}")
    else
        _comp_complete_known_hosts "$@"
    fi
}
_parrot_extra_prepare_hosts() {
    local tool spec file fn
    for tool in traceroute showmount fping dig; do
        [[ -e /usr/share/bash-completion/completions/$tool ]] && continue
        spec=$(complete -p "$tool" 2>/dev/null)
        [[ $spec == *' -F _comp_complete_known_hosts '* || $spec == *' -F _parrot_extra_host_completion '* ]] || continue
        file=$HOME/.local/share/bash-completion/completions/$tool
        [[ -r $file ]] || continue
        source "$file"
        fn=_parrot_extra_${tool//-/_}
        declare -F "$fn" >/dev/null || continue
        _parrot_extra_host_functions[$tool]=$fn
        complete -o bashdefault -o default -F _parrot_extra_host_completion "$tool"
    done
}
_parrot_extra_prepare_hosts
unset -f _parrot_extra_prepare_hosts

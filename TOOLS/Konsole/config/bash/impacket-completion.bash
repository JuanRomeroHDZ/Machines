# Generado del código argparse instalado. No ejecuta herramientas al completar.
_parrot_impacket_options() {
    local cur prev cword opts
    local -a words
    COMPREPLY=()
    _get_comp_words_by_ref -n = cur prev words cword
    case $prev in
        -action-file|-configfile|-file|-identity-file|-input-file|-inputfile|-keytab|-lootdir|-ntds|-output-file|-outputdir|-outputfile|-sam|-save-file|-security|-system) _filedir; return ;;
    esac
    case ${words[0]##*/} in
        impacket-Get-GPPPassword) opts='-aesKey -base-dir -dc-ip -debug -hashes -k -no-pass -port -share -target-ip -ts -xmlfile' ;;
        impacket-GetADUsers) opts='-aesKey -all -dc-host -dc-ip -debug -hashes -k -no-pass -ts -user' ;;
        impacket-GetNPUsers) opts='-aesKey -dc-host -dc-ip -debug -format -hashes -k -no-pass -outputfile -request -ts -usersfile' ;;
        impacket-GetUserSPNs) opts='-aesKey -dc-host -dc-ip -debug -hashes -k -machine-only -no-pass -no-preauth -no-rc4 -outputfile -request -request-machine -request-user -save -stealth -target-domain -ts -usersfile' ;;
        impacket-addcomputer) opts='-aesKey -baseDN -computer-group -computer-name -computer-pass -dc-host -dc-ip -debug -delete -domain-netbios -hashes -k -method -no-add -no-pass -port -ts' ;;
        impacket-atexec) opts='-aesKey -codec -dc-ip -debug -hashes -k -keytab -no-pass -session-id -silentcommand -ts' ;;
        impacket-dcomexec) opts='-A -aesKey -codec -com-version -dc-ip -debug -hashes -k -keytab -no-pass -nooutput -object -share -shell-type -silentcommand -ts' ;;
        impacket-dpapi) opts='--export --target -aesKey -dc-ip -debug -entropy -entropy-file -entry -file -hashes -k -key -no-pass -password -pvk -security -sid -system -t -ts -vcrd -vpol' ;;
        impacket-esentutl) opts='-debug -page -table -ts' ;;
        impacket-exchanger) opts='-basic -count -debug -guid -guid-file -hashes -lookup-type -name -output-file -output-type -rows-per-request -rpc-hostname -start-dnt -stop-dnt -ts' ;;
        impacket-findDelegation) opts='-aesKey -dc-host -dc-ip -debug -disabled -hashes -k -no-pass -target-domain -ts -user' ;;
        impacket-getArch) opts='-debug -target -targets -timeout -ts' ;;
        impacket-getPac) opts='-debug -hashes -targetUser -ts' ;;
        impacket-getST) opts='-additional-ticket -aesKey -altservice -dc-ip -debug -dmsa -force-forwardable -hashes -impersonate -k -no-pass -renew -self -spn -ts -u2u' ;;
        impacket-getTGT) opts='-aesKey -dc-ip -debug -hashes -k -no-pass -principalType -service -ts' ;;
        impacket-goldenPac) opts='-c -dc-ip -debug -hashes -target-ip -ts -w' ;;
        impacket-karmaSMB) opts='--help -config -debug -smb2support -ts' ;;
        impacket-keylistattack) opts='-aesKey -dc-ip -debug -domain -full -hashes -k -kdc -no-pass -rodcKey -rodcNo -t -target-ip -tf -ts' ;;
        impacket-kintercept) opts='--listen-addr --listen-port --reply-handler --request-handler --server-port -debug -ts' ;;
        impacket-lookupsid) opts='-debug -domain-sids -hashes -k -no-pass -port -target-ip -ts' ;;
        impacket-machine_role) opts='-aesKey -dc-ip -debug -hashes -k -no-pass -port -target-ip -ts' ;;
        impacket-mimikatz) opts='-aesKey -dc-ip -debug -file -hashes -k -no-pass -target-ip -ts' ;;
        impacket-mqtt_check) opts='--help -client-id -debug -port -ssl -ts' ;;
        impacket-mssqlclient) opts='--app-name --host-name -aesKey -command -db -dc-ip -debug -file -hashes -k -no-pass -port -show -target-ip -ts -windows-auth' ;;
        impacket-mssqlinstance) opts='-debug -timeout -ts' ;;
        impacket-netview) opts='-aesKey -dc-ip -debug -delay -hashes -k -max-connections -no-pass -noloop -target -targets -ts -user -users' ;;
        impacket-ntfs-read) opts='-debug -extract -ts' ;;
        impacket-ntlmrelayx) opts='--adcs --add-computer --add-dns-record --all --altname --cert-outfile-path --delegate-access --dump-adcs --dump-gmsa --dump-hashes --dump-laps --enum-local-admins --escalate-user --export-type --help --http-port --imap-max --interactive --interface-ip --ipv6 --keep-relaying --keyword --lootdir --mailbox --mssql-db --mssql-port --no-acl --no-da --no-dump --no-http-server --no-mssql-server --no-multirelay --no-raw-server --no-rdp-server --no-rpc-server --no-smb-server --no-validate-privs --no-wcf-server --no-winrm-server --output-file --pfx-password --query --random --raw-port --rdp-port --remove-mic --remove-sign-seal --rpc-attack --rpc-port --sccm-dp --sccm-dp-extensions --sccm-dp-files --sccm-policies --sccm-policies-clientname --sccm-policies-sleep --serve-image --shadow-credentials --shadow-target --sid --smb-port --target --template --wcf-port --wpad-auth-num --wpad-host -6 -a -auth-smb -c -codec -debug -dh -domain -e -h -hashes-smb -http-api-port -i -icpr-ca-name -im -ip -k -l -m -machine-account -machine-hashes -ntlmchallenge -of -q -r -ra -remove-target -rpc-mode -rpc-smb-port -rpc-use-smb -smb2support -socks -socks-address -socks-port -t -tf -ts -w -wa -wh' ;;
        impacket-psexec) opts='-aesKey -c -codec -dc-ip -debug -file -hashes -k -keytab -no-pass -path -port -remote-binary-name -service-name -target-ip -ts' ;;
        impacket-raiseChild) opts='-aesKey -debug -hashes -k -no-pass -target-exec -targetRID -ts -w' ;;
        impacket-rbcd) opts='-action -aesKey -dc-host -dc-ip -debug -delegate-from -delegate-to -hashes -k -no-pass -ts -use-ldaps' ;;
        impacket-rdp_check) opts='--ipv6 -6 -debug -hashes -ts' ;;
        impacket-reg) opts='--persistent -aesKey -dc-ip -debug -hashes -k -keyName -no-pass -o -port -s -target-ip -ts -v -va -vd -ve -vt' ;;
        impacket-registry-read) opts='-debug -name -recursive -ts' ;;
        impacket-rpcdump) opts='-debug -hashes -port -target-ip -ts' ;;
        impacket-rpcmap) opts='-auth-level -auth-rpc -auth-transport -brute-opnums -brute-uuids -brute-versions -debug -hashes-rpc -hashes-transport -no-pass -opnum-max -port -target-ip -ts -uuid -version-max' ;;
        impacket-sambaPipe) opts='-aesKey -dc-ip -debug -hashes -k -no-pass -port -so -target-ip -ts' ;;
        impacket-samrdump) opts='-aesKey -csv -dc-ip -debug -hashes -k -no-pass -port -target-ip -ts' ;;
        impacket-secretsdump) opts='-aesKey -bootkey -dc-ip -debug -exec-method -hashes -history -just-dc -just-dc-ntlm -just-dc-user -k -keytab -ldapfilter -no-pass -ntds -outputfile -pwd-last-set -remoteSSWMI-local-path -remoteSSWMI-remote-volume -resumefile -rodcKey -rodcNo -sam -security -skip-sam -skip-security -skip-user -system -target-ip -ts -use-keylist -use-remoteSSWMI -use-remoteSSWMI-NTDS -use-vss -user-status' ;;
        impacket-services) opts='-aesKey -dc-ip -debug -display -hashes -k -name -no-pass -password -path -port -service_type -start_name -start_type -target-ip -ts' ;;
        impacket-smbclient) opts='-aesKey -dc-ip -debug -hashes -inputfile -k -no-pass -outputfile -port -target-ip -ts' ;;
        impacket-smbexec) opts='-aesKey -codec -dc-ip -debug -hashes -k -keytab -mode -no-pass -port -service-name -share -shell-type -target-ip -ts' ;;
        impacket-smbserver) opts='--interface-address --ipv6 -6 -comment -computeraccountaes -computeraccountdomain -computeraccounthash -computeraccountname -computeraccountpassword -dc-ip -debug -disablekerberos -disablentlm -dropssp -hashes -ip -outputfile -password -port -readonly -smb2support -ts -username' ;;
        impacket-ticketConverter) opts='--base64 -b' ;;
        impacket-ticketer) opts='-aesKey -dc-ip -debug -domain -domain-sid -duration -extra-pac -extra-sid -groups -hashes -impersonate -keytab -nthash -old-pac -password -request -spn -ts -user -user-id' ;;
        impacket-wmiexec) opts='-A -aesKey -codec -com-version -dc-ip -debug -hashes -k -keytab -no-pass -nooutput -share -shell-type -silentcommand -target-ip -ts' ;;
        impacket-wmipersist) opts='-aesKey -com-version -dc-ip -debug -filter -hashes -k -name -no-pass -timer -ts -vbs' ;;
        impacket-wmiquery) opts='-aesKey -com-version -dc-ip -debug -file -hashes -k -namespace -no-pass -rpc-auth-level -ts' ;;
        *) return ;;
    esac
    if [[ -z $cur || $cur == -* ]]; then
        mapfile -t COMPREPLY < <(compgen -W "$opts" -- "$cur")
    else
        _filedir
    fi
}

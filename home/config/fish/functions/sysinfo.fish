function sysinfo --description 'Print basic system information'
    uname -a
    if type -q lsb_release
        lsb_release -a 2>/dev/null
    else if test -f /etc/os-release
        cat /etc/os-release
    end
end

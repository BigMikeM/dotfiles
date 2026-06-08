function git-root --description 'Change directory to current git repository root'
    set -l root (git rev-parse --show-toplevel 2>/dev/null)
    if test -n "$root"
        cd "$root"
    else
        echo "Not inside a git repository"
        return 1
    end
end

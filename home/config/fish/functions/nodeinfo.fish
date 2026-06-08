function nodeinfo --description 'Show node and npm versions and paths'
    if not type -q node
        echo "node is not installed"
        return 1
    end

    node --version
    if type -q npm
        npm --version
    else
        echo "npm is not installed"
    end

    command -s node
    if type -q npm
        command -s npm
    end
end

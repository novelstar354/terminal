# Utility commands

function mkcd() {
    if [[ -z "$1" ]]; then
        echo "Usage: mkcd DIRECTORY"
        return 1
    fi

    mkdir -p -- "$1" && cd -- "$1"
}

function cleanup() {
    sudo apt clean
}

function update() {
    sudo apt update && sudo apt upgrade
}

function cls() {
    clear
}

function command_count() {
    fc -l -1 | wc -l
}

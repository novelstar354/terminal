# ==========================================
# STAR SYSTEM
# ==========================================

sysinfo() {
    echo "STAR SYSTEM INFORMATION"
    echo "OS: $(. /etc/os-release && echo "$PRETTY_NAME")"
    echo "Kernel: $(uname -r)"
    echo "Architecture: $(uname -m)"
    echo "Hostname: $(hostname)"
    echo "User: $USER"
    uptime
}

memory() {
    free -h
}

disk() {
    df -h
}

processes() {
    ps aux --sort=-%mem | head -15
}

monitor() {
    if command -v btop >/dev/null 2>&1; then
        btop
    else
        top
    fi
    }

uptime() {
    command uptime
}

# APT更新
update() {
    sudo apt update && sudo apt upgrade
}

# APTキャッシュ整理
cleanup() {
    sudo apt clean
}

t(){
    cd ./tor-browser
    ./start-tor-browser.desktop
    cd ~
}

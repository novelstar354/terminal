# Git commands

function gstatus() {
    git status
}

function gbranch() {
    git branch
}

function glog() {
    git log --oneline --graph --decorate -15
}

function gsync() {
    git pull
}

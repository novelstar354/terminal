# ==========================================
# STAR TERMINAL
# Integrated Zsh Environment
# ==========================================

# Basic
autoload -Uz colors
colors
autoload -Uz compinit
compinit
autoload -Uz add-zsh-hook
autoload -Uz vcs_info
zmodload zsh/datetime

setopt AUTO_CD
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt SHARE_HISTORY
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY
setopt PROMPT_SUBST

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

bindkey '^R' history-incremental-search-backward
bindkey '^P' up-line-or-history
bindkey '^N' down-line-or-history

# Git
zstyle ':vcs_info:git:*' formats ' %F{magenta} %b%f'
zstyle ':vcs_info:git:*' actionformats ' %F{red} %b (%a)%f'

# Command timer
STARCMD_START=""

star_timer_start() {
    STARCMD_START=$EPOCHREALTIME
}

star_prompt_update() {
    vcs_info

    if [[ -n "$STARCMD_START" ]]; then
        local elapsed
        elapsed=$(( EPOCHREALTIME - STARCMD_START ))
        print -P "\n%F{yellow}[Finished in ${elapsed}s]%f"
        STARCMD_START=""
    fi
}

add-zsh-hook -d preexec star_timer_start 2>/dev/null
add-zsh-hook -d precmd star_prompt_update 2>/dev/null
add-zsh-hook preexec star_timer_start
add-zsh-hook precmd star_prompt_update

# Prompt
PROMPT='%F{cyan}╭─%f %F{#7CFFB2}%n%f%F{white}@%f%F{#65CFFF}%m%f
%F{cyan}│%f %F{#B7A1FF}%~%f${vcs_info_msg_0_}
%F{cyan}╰─%f %F{#FFD166}❯%f '

# Aliases
alias cls='clear'
alias c='clear'
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias home='cd ~'
alias reload='source ~/.zshrc'
alias h='history'

# Load STAR commands
STARDIR="$HOME/.zsh"

for file in "$STARDIR"/commands/*.zsh(N); do
    source "$file"
done

for file in "$STARDIR"/functions/*.zsh(N); do
    source "$file"
done

# Autosuggestions
if [[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Syntax highlighting
if [[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

    # Bright command colors
    ZSH_HIGHLIGHT_STYLES[command]='fg=#7CFFB2,bold'
    ZSH_HIGHLIGHT_STYLES[precommand]='fg=#7CFFB2,bold'
    ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=#7CFFB2,bold'
    ZSH_HIGHLIGHT_STYLES[builtin]='fg=#65CFFF,bold'
    ZSH_HIGHLIGHT_STYLES[alias]='fg=#B7A1FF,bold'
fi

# Completion
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Startup screen
clear
print -P "%F{cyan}"
print -P "  %BSTAR TERMINAL%b"
print -P "  %F{white}Linux Command Center%f"
print ""
print -P "%F{green}  READY%f  %F{white}Zsh $ZSH_VERSION%f"
print -P "%F{white}  Type help to see commands.%f"
print ""

# Load custom functions
for file in "$ZDOTDIR/functions/"*.zsh(N); do
    source "$file"
done

# History settings
HISTFILE="$XDG_STATE_HOME/.zsh_history"
HISTSIZE=120000
SAVEHIST=100000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY
setopt HIST_VERIFY

# Export variables
export VISUAL='nvim'
export EDITOR="$VISUAL"

# Setup path
typeset -U path
path=("$HOMEBREW_PREFIX/sbin" $path)
path=("$HOMEBREW_PREFIX/bin" $path)

# Keybindings
bindkey -v '^?' backward-delete-char
bindkey '^P' history-search-backward
bindkey '^N' history-search-forward

# Aliases
alias ls='ls -F'
alias tree='tree -F --dirsfirst --noreport'
alias wget='wget --no-hsts'

# Enable plugins
defer plug 'zsh-users/zsh-completions'
defer plug 'Aloxaf/fzf-tab'

# Completion setup
fpath+=("$HOMEBREW_PREFIX/share/zsh/site-functions")
autoload -Uz compinit && defer compinit -i -d "$XDG_CACHE_HOME/.zcompdump"
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/.zcompcache"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu no
zstyle ':fzf-tab:*' fzf-flags \
    --no-info --no-separator --pointer='' --marker='  ' --color=fg:7,bg+:8

# Enable prompt substitution
setopt PROMPT_SUBST

# Prompt
PS1='%n@%m %1~${GIT_STATUS} %# '

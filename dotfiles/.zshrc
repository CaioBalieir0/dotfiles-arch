# =========================
# AUTOSUGGEST
# =========================
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

ZSH_AUTOSUGGEST_STRATEGY=(history completion match_prev_cmd)
ZSH_AUTOSUGGEST_USE_ASYNC=true
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=100

# Visual da sugestão
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#6c7086,italic"

# Limpar sugestão
bindkey '^]' autosuggest-clear

bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line
bindkey "^[[3~" delete-char
bindkey "^H" backward-kill-word
bindkey "^[[3;5~" kill-word
bindkey "^[[1;5D" backward-word
bindkey "^[[1;5C" forward-word

# ===============
# ALIASES
# ===============
[[ -f "$HOME/.config/zsh/aliases.zsh" ]] && source "$HOME/.config/zsh/aliases.zsh"

# =========================
# FZF
# =========================
source /usr/share/fzf/key-bindings.zsh

# =========================
# HISTORY SUBSTRING SEARCH
# =========================
source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# =========================
# HISTORY
# =========================
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history

setopt appendhistory
setopt sharehistory
setopt hist_ignore_dups
setopt hist_ignore_space
setopt inc_append_history
setopt hist_find_no_dups

# ====================
# FUNCTIONS
# ====================
[[ -f "$HOME/.config/zsh/functions.zsh" ]] && source "$HOME/.config/zsh/functions.zsh"

# =========================
# STARSHIP
# =========================

autoload -Uz add-zsh-hook
add-zsh-hook precmd _update_starship_git_context

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
export _ZO_MAXAGE=50000
export MANPAGER="bat -plman"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
# Só roda no terminal interativo
if [[ -o interactive && "$TERM_PROGRAM" != "vscode" && "$TERM_PROGRAM" != "cursor" ]]; then
    fastfetch
    ~/.local/bin/ports54
fi

# =========================
# SYNTAX HIGHLIGHTING
# sempre por último
# =========================
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
export PATH="$HOME/.local/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"
export PNPM_CONFIG_STRICT_DEP_BUILDS=false
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

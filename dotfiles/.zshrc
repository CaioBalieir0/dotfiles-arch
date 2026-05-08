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
alias ls='eza -a --icons'
alias lt='eza -T --icons'
alias lz='lazydocker'
alias rr='ranger'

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
fzf_dirs() {
  cd "$(find . -type d | fzf +s)" || return
}

zfz() {
  cd "$(zoxide query -l | fzf +s)" || return
}

fzf_git_branch() {
  local branch
  branch=$(git branch --all --color=always | fzf --ansi --no-sort --reverse --prompt="Branch> ") || return
  git checkout "$(echo "$branch" | sed 's/.* //')"
}

kill_port() {
  local pid
  pid=$(lsof -i -P -n | fzf --prompt="Escolha o processo para matar> " | awk '{print $2}') || return

  if [[ -n "$pid" ]]; then
    echo "Encerrando processo $pid..."
    kill "$pid"
    sleep 2

    if kill -0 "$pid" 2>/dev/null; then
      echo "Forçando encerramento..."
      kill -9 "$pid"
    fi
  fi
}

port54() {
  echo "=== PORTAS TCP LOCAIS ==="
  lsof -iTCP -sTCP:LISTEN -Pn | grep ':54' || echo "nenhuma porta local 54 encontrada"

  echo
  echo "=== PORTAS DOCKER ==="
  docker ps --format "table {{.Names}}\t{{.Ports}}" | grep ':54' || echo "nenhum container docker com porta 54 encontrado"

  echo
  echo "=== TÚNEIS SSH ==="
  ps -ef | grep '[s]sh.*-L.*:54' || echo "nenhum túnel ssh com porta 54 encontrado"
}

# =========================
# STARSHIP
# =========================
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
export _ZO_MAXAGE=50000
command -v brew >/dev/null 2>&1 && eval "$(brew shellenv)"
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

fzf_dirs() {
  cd -- "$(
    find . -type d \
      -not -path '*/node_modules/*' \
      -not -path '*/.git/*' |
    fzf --exact --delimiter=/ --nth=-1
  )" || return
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

_github_url_from_origin() {
    local remote_url repo_path
    remote_url=$(git remote get-url origin 2>/dev/null) || return 1

    case "$remote_url" in
        git@github.com:*) repo_path="${remote_url#git@github.com:}" ;;
        https://github.com/*) repo_path="${remote_url#https://github.com/}" ;;
        http://github.com/*) repo_path="${remote_url#http://github.com/}" ;;
        *) return 1 ;;
    esac

    repo_path="${repo_path%.git}"
    [[ -n "$repo_path" ]] || return 1
    printf 'https://github.com/%s' "$repo_path"
}

_update_starship_git_context() {
    if ! git rev-parse --is-inside-work-tree &>/dev/null; then
        unset CURRENT_GIT_BRANCH_LINK CURRENT_PR_NUMBER
        return
    fi

    local branch github_url branch_url cache_file
    branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null || git rev-parse --abbrev-ref HEAD 2>/dev/null) || {
        unset CURRENT_GIT_BRANCH_LINK CURRENT_PR_NUMBER
        return
    }

    if [[ "$branch" == "HEAD" ]]; then
        unset CURRENT_GIT_BRANCH_LINK CURRENT_PR_NUMBER
        return
    fi

    local branch_text pr_text
    branch_text=$(starship module git_branch 2>/dev/null)

    if github_url=$(_github_url_from_origin); then
        branch_url="$github_url/tree/$branch"
        export CURRENT_GIT_BRANCH_LINK=$'\e]8;;'"$branch_url"$'\a'"$branch_text"$'\e]8;;\a'
    else
        export CURRENT_GIT_BRANCH_LINK="$branch_text"
    fi

    cache_file="/tmp/starship_pr_${branch//\//_}"

    local num url
    if [[ -s "$cache_file" ]]; then
        {
            IFS= read -r num
            IFS= read -r url
        } < "$cache_file"
        if [[ "$num" =~ ^[0-9]+$ ]] && [[ "$url" =~ ^https:// ]]; then
            pr_text=$'\e[1;33m#'"$num"$'\e[0m'
            export CURRENT_PR_NUMBER=$'\e]8;;'"$url"$'\a'"$pr_text"$'\e]8;;\a'
        else
            unset CURRENT_PR_NUMBER
        fi
    else
        unset CURRENT_PR_NUMBER
    fi

    local needs_update=0
    [[ ! -s "$cache_file" ]] && needs_update=1
    [[ -z "$url" || ! "$url" =~ ^https:// ]] && needs_update=1
    [[ -s "$cache_file" ]] && (( $(date +%s) - $(stat -c %Y "$cache_file") >= 300 )) && needs_update=1

    if (( needs_update )); then
        (
            local result n u
            result=$(gh pr view --json number,url --jq '"\(.number)\n\(.url)"' 2>/dev/null)
            n=${result%%$'\n'*}
            u=${result##*$'\n'}
            if [[ "$n" =~ ^[0-9]+$ ]] && [[ "$u" =~ ^https:// ]]; then
                printf '%s\n%s\n' "$n" "$u" > "$cache_file"
            fi
        ) &!
    fi
}

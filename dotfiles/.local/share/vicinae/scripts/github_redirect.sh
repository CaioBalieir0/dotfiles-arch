#!/usr/bin/env bash
# Open the matching GitHub repository in the browser.
# @vicinae.schemaVersion 1
# @vicinae.title GH
# @vicinae.icon 🗃️
# @vicinae.mode fullOutput
# @vicinae.argument1 { "type": "text", "placeholder": "repo" }

# Set your GitHub personal access token here.
ACCESS_TOKEN=''

# GitHub user and organization to search.
USER='your-github-user'
ORG='your-github-org'

REPO_NAME="$1"

get_repos() {
    local headers=(-H "Authorization: token $ACCESS_TOKEN")
    local repos=''

    # Obter repositórios do usuário
    local user_url='https://api.github.com/user/repos'
    while [[ -n "$user_url" ]]; do
        response=$(curl -si "${headers[@]}" "$user_url")
        repos+=$(echo "$response" | awk '/^\r?$/{found=1; next} found{print}')
        user_url=$(echo "$response" | grep -i '^link:' | grep -o '<[^>]*>; rel="next"' | grep -o 'https://[^>]*')
    done

    # Obter repositórios da organização
    local org_url="https://api.github.com/orgs/$ORG/repos"
    while [[ -n "$org_url" ]]; do
        response=$(curl -si "${headers[@]}" "$org_url")
        repos+=$(echo "$response" | awk '/^\r?$/{found=1; next} found{print}')
        org_url=$(echo "$response" | grep -i '^link:' | grep -o '<[^>]*>; rel="next"' | grep -o 'https://[^>]*')
    done

    # Combinar repositórios do usuário e da organização
    echo "$repos"
}

# Procurar repositório correspondente usando expressão regular
repos=$(get_repos)
result=$(echo "$repos" | python3 -c "
import sys, json, re
repos = []
for chunk in sys.stdin.read().split(']['):
    chunk = chunk.strip().lstrip('[').rstrip(']')
    try:
        repos += json.loads('[' + chunk + ']')
    except:
        pass
query = '${REPO_NAME}'
matched = [r for r in repos if isinstance(r, dict) and re.search(query, r.get('name', ''), re.IGNORECASE)]
exact = [r for r in matched if r.get('name', '') == query]
if exact:
    print('EXACT:' + exact[0]['html_url'])
elif len(matched) == 1:
    print('EXACT:' + matched[0]['html_url'])
elif len(matched) > 1:
    print('MULTIPLE:')
    for r in matched:
        print(r['name'] + ' -> ' + r['html_url'])
")

if [[ "$result" == EXACT:* ]]; then
    brave-browser "${result#EXACT:}"
    vicinae toggle
elif [[ "$result" == MULTIPLE:* ]]; then
    echo "🔍 Múltiplos repositórios encontrados:"
    echo ""
    echo "${result#MULTIPLE:}"
else
    echo "Repositório \"$REPO_NAME\" não encontrado."
fi

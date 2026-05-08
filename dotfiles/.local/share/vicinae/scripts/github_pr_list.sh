#!/usr/bin/env bash
# List open pull requests for matching GitHub repositories.
# @vicinae.schemaVersion 1
# @vicinae.title PR
# @vicinae.icon 👀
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

# Procurar repositórios correspondentes usando expressão regular
repos=$(get_repos)
matched_repos=$(echo "$repos" | python3 -c "
import sys, json, re
repos = []
for chunk in sys.stdin.read().split(']['):
    chunk = chunk.strip().lstrip('[').rstrip(']')
    try:
        repos += json.loads('[' + chunk + ']')
    except:
        pass
match = re.compile('.*${REPO_NAME}.*', re.IGNORECASE)
seen = set()
for r in repos:
    if not isinstance(r, dict):
        continue
    fn = r.get('full_name', '')
    name = r.get('name', '')
    if match.match(name) and fn not in seen:
        seen.add(fn)
        print(fn + '|' + name)
")

if [[ -z "$matched_repos" ]]; then
    echo "❌ Repositório \"$REPO_NAME\" não encontrado."
    exit 1
fi

while IFS='|' read -r full_name repo_name; do
    prs=$(curl -s -H "Authorization: token $ACCESS_TOKEN" \
        "https://api.github.com/repos/$full_name/pulls?state=open&per_page=100")

    pr_lines=$(echo "$prs" | python3 -c "
import sys, json
try:
    prs = json.load(sys.stdin)
except:
    prs = []
for pr in prs:
    if isinstance(pr, dict):
        head = pr['head']['ref']
        base = pr['base']['ref']
        print(pr['html_url'] + '|' + pr['user']['login'] + '|' + head + '|' + base)
")

    if [[ -n "$pr_lines" ]]; then
        echo "📁 $repo_name"
        while IFS='|' read -r pr_url pr_author pr_head pr_base; do
            echo "   🔀 $pr_url — $pr_author ($pr_head → $pr_base)"
        done <<< "$pr_lines"
    fi
done <<< "$matched_repos"

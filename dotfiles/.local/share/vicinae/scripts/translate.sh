#!/usr/bin/env bash
# Translate text between languages with Google Translate.
# @vicinae.schemaVersion 1
# @vicinae.title trad
# @vicinae.icon 🌐
# @vicinae.mode fullOutput
# @vicinae.argument1 { "type": "text", "placeholder": "source (e.g. en)", "optional": true }
# @vicinae.argument2 { "type": "text", "placeholder": "target (e.g. pt)", "optional": true }
# @vicinae.argument3 { "type": "text", "placeholder": "text to translate" }

SOURCE="${1:-en}"
TARGET="${2:-pt}"
TEXT="$3"

if [[ -z "$TEXT" ]]; then
  echo "Uso: $0 [idioma_origem] [idioma_destino] <texto>" >&2
  exit 1
fi

ENCODED=$(python3 -c "import urllib.parse, sys; print(urllib.parse.quote(sys.argv[1]))" "$TEXT")

RESPONSE=$(curl -s "https://translate.googleapis.com/translate_a/single?client=gtx&sl=${SOURCE}&tl=${TARGET}&dt=t&q=${ENCODED}")

TRANSLATED=$(python3 -c "
import sys, json
data = json.loads(sys.argv[1])
print(''.join(part[0] for part in data[0] if part[0]))
" "$RESPONSE")

echo "🌐 Tradução para: ${TARGET}"
echo ""
echo "💬 ${TRANSLATED}"

#!/bin/bash

GREEN='\033[0;32m'
NC='\033[0m'
nl=$'\n'

# Get dirs and langs once
dirs=$(find . -maxdepth 1 -mindepth 1 -type d -not -name '.*' | sort)
langs=$(find . -name "*.properties" -not -path "./.generated/*" | xargs -I{} basename {} .properties | sort -u)

# Build header
header="| Language |"
separator="|---|"
while read -r dir; do
  header+=" $(basename "$dir") |"
  separator+="---|"
done <<< "$dirs"

output="${header}${nl}${separator}${nl}"

# Build one row per language
while read -r lang; do
  row="| \`${lang}\` |"
  while read -r dir; do
    file="${dir}/${lang}.properties"
    total=0
    [ -f "$file" ] && total=$(grep -c '=' "$file")

    if [ "$total" -eq 0 ]; then
      row+=" ➖ N/A |"
      continue
    fi

    empty=$(grep -c '^[^=]*=$' "$file")
    filled=$((total - empty))
    pct=$((filled * 100 / total))

    if [ "$pct" -eq 100 ]; then row+=" ✅ 100% (${filled} / ${total}) |"
    elif [ "$pct" -ge 50 ]; then row+=" 🟡 ${pct}% (${filled} / ${total}) |"
    else row+=" ❌ ${pct}% (${filled} / ${total}) |"
    fi
  done <<< "$dirs"
  output+="${row}${nl}"
done <<< "$langs"

# Inject into README.md
if ! grep -q '<!-- PROGRESS_START -->' README.md || ! grep -q '<!-- PROGRESS_END -->' README.md; then
  echo "Progress markers not found in README.md" >&2
  exit 1
fi

OUTPUT="$output" perl -i -0pe 's/(<!-- PROGRESS_START -->).*?(<!-- PROGRESS_END -->)/$1\n$ENV{OUTPUT}\n$2/s' README.md || exit 1

printf "📊 Progress table updated in ${GREEN}README.md${NC}\n"
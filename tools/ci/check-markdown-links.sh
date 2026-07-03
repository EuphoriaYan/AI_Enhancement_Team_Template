#!/usr/bin/env bash
set -euo pipefail

status=0

while IFS= read -r -d '' file; do
  dir="$(dirname "$file")"
  while IFS= read -r match; do
    link="${match#*](}"
    link="${link%)}"
    link="${link%%#*}"
    link="${link#<}"
    link="${link%>}"

    case "$link" in
      ""|\#*|http://*|https://*|mailto:*) continue ;;
    esac

    if [[ ! -e "$dir/$link" ]]; then
      echo "Broken markdown link in $file: $link"
      status=1
    fi
  done < <(grep -Eo '\[[^]]+\]\([^)]+\)' "$file" || true)
done < <(find . -type f \( -name '*.md' -o -name '*.mdc' \) -print0)

exit "$status"

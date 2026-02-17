#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 3 ]]; then
  echo "Usage: $0 <html_file> <dark|light> <github_user_or_org>"
  exit 1
fi

HTML_FILE="$1"
MODE="$2"
OWNER="$3"

if [[ ! -f "$HTML_FILE" ]]; then
  echo "File not found: $HTML_FILE"
  exit 1
fi

if [[ "$MODE" == "dark" ]]; then
  URL="https://cdn.jsdelivr.net/gh/$OWNER/shared-simulation-style-system@main/themes/dark-refraction-theme.css"
elif [[ "$MODE" == "light" ]]; then
  URL="https://cdn.jsdelivr.net/gh/$OWNER/shared-simulation-style-system@main/themes/light-half-atwood-theme.css"
else
  echo "Mode must be dark or light"
  exit 1
fi

TAG="<link rel=\"stylesheet\" href=\"$URL\" />"

if grep -Fq "$URL" "$HTML_FILE"; then
  echo "Theme already present in $HTML_FILE"
  exit 0
fi

perl -0777 -i -pe "s#</head>#  $TAG\n</head>#" "$HTML_FILE"

echo "Added $MODE theme link to $HTML_FILE"

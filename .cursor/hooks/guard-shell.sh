#!/bin/bash
set -euo pipefail
INPUT="$(cat)"

if printf '%s' "$INPUT" | grep -Eiq '(rm -rf /|git push.*--force|npm install|pnpm add|yarn add|\.ssh/id_)'; then
  printf '{"permission":"deny","user_message":"Blocked: openrelay-skills must remain a pure Markdown/skills bundle with no package installs or destructive commands."}\n'
  exit 2
fi
exit 0

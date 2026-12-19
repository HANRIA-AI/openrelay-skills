#!/bin/bash
set -euo pipefail
cat > /dev/null

# 1. Enforce zero node_modules or compiled binaries inside skills/
if find skills -name "node_modules" -o -name "*.so" -o -name "*.dylib" -o -name "*.exe" -o -name "*.wasm" | grep -q .; then
  printf '{"followup_message":"Prohibited binary or node_modules detected under skills/. Remove it to satisfy Hanria supply-chain policy."}\n'
  exit 0
fi

# 2. Verify every skill folder has a SKILL.md with YAML frontmatter (name + description)
for d in skills/*/; do
  if [ ! -f "${d}SKILL.md" ]; then
    printf '{"followup_message":"Missing SKILL.md in %s. Add a valid SKILL.md before finishing."}\n' "$d"
    exit 0
  fi
  if ! head -n 1 "${d}SKILL.md" | grep -qx -- '---'; then
    printf '{"followup_message":"%sSKILL.md is missing YAML frontmatter (---). Fix frontmatter before finishing."}\n' "$d"
    exit 0
  fi
  if ! grep -q '^name:' "${d}SKILL.md" || ! grep -q '^description:' "${d}SKILL.md"; then
    printf '{"followup_message":"%sSKILL.md must include both name: and description: in YAML frontmatter."}\n' "$d"
    exit 0
  fi
done
exit 0

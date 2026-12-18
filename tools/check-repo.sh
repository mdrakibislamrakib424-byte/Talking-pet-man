#!/usr/bin/env bash
# Repo hygiene checks (fast, no Godot needed).
set -euo pipefail
cd "$(dirname "$0")/.."; FAIL=0
need() { [ -e "$1" ] || { echo "MISSING: $1"; FAIL=1; }; }
for f in README.md DECISIONS.md .gitignore .gitattributes docs/asset-register.csv docs/03-feature-priority.md \
         project.godot export_presets.cfg tools/versions.env; do need "$f"; done
BAD="$(git ls-files | grep -Ei '\.(keystore|jks|p12|apk|aab)$|(^|/)\.env$' || true)"
if [ -n "$BAD" ]; then echo "FORBIDDEN files committed (secrets/builds):"; echo "$BAD"; FAIL=1; fi
[ "$FAIL" = 0 ] && echo "Repo checks passed." || exit 1

#!/usr/bin/env bash
# Imports the project headless and syntax-checks every GDScript file.
set -euo pipefail
cd "$(dirname "$0")/.."; export PATH="$HOME/.local/bin:$PATH"; mkdir -p build
echo "== Import =="; timeout 300 godot --headless --path . --import > build/import.log 2>&1 || true
cat build/import.log
if grep -Eq "SCRIPT ERROR|Parse Error|ERROR: Failed loading" build/import.log; then echo "Import errors found"; exit 1; fi
echo "== GDScript syntax check =="; FAIL=0
while IFS= read -r f; do
  if ! godot --headless --path . --check-only --script "res://${f#./}" >/dev/null 2>&1; then echo "SYNTAX ERROR: $f"; FAIL=1; else echo "ok: $f"; fi
done < <(find . -name '*.gd' -not -path './.godot/*' | sort)
[ "$FAIL" = 0 ] && echo "Godot validation passed." || exit 1

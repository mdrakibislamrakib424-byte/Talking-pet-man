#!/usr/bin/env bash
# One command to prepare a fresh Codespace: bash tools/setup-dev.sh
set -euo pipefail
cd "$(dirname "$0")/.."
grep -q '.local/bin' "$HOME/.bashrc" 2>/dev/null || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
export PATH="$HOME/.local/bin:$PATH"
git lfs install || true
bash tools/install-godot.sh
bash tools/install-android-sdk.sh
bash tools/configure-godot-android.sh
echo "SETUP COMPLETE. Next: bash tools/validate-godot.sh  then  bash tools/build-debug.sh"

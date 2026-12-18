#!/usr/bin/env bash
# Checks every .glb/.gltf in assets/models: scale, triangles, materials, skeleton.
set -euo pipefail
cd "$(dirname "$0")/.."; export PATH="$HOME/.local/bin:$PATH"; mkdir -p build
timeout 300 godot --headless --path . --import > build/import.log 2>&1 || true
godot --headless --path . --script res://tests/asset_check.gd 2>&1 | tee build/asset-check.log
if grep -q "^FAIL" build/asset-check.log; then echo "Asset check FAILED"; exit 1; fi
echo "Asset check finished."

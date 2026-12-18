#!/usr/bin/env bash
# Installs the pinned Godot editor + export templates (with SHA-512 check).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"; source "$ROOT/tools/versions.env"
TAG="${GODOT_VERSION}-${GODOT_CHANNEL}"
BASE="https://github.com/godotengine/godot/releases/download/${TAG}"
BIN="$HOME/.local/bin"; TPL="$HOME/.local/share/godot/export_templates/${GODOT_VERSION}.${GODOT_CHANNEL}"
EDITOR_ZIP="Godot_v${TAG}_linux.x86_64.zip"; TPL_ZIP="Godot_v${TAG}_export_templates.tpz"
mkdir -p "$BIN"
if [ -x "$BIN/godot" ] && "$BIN/godot" --version 2>/dev/null | grep -q "^${GODOT_VERSION}\.${GODOT_CHANNEL}"; then
  echo "Godot ${TAG} editor already installed."; EDITOR_OK=1; else EDITOR_OK=0; fi
if [ -f "$TPL/android_debug.apk" ]; then echo "Export templates already installed."; TPL_OK=1; else TPL_OK=0; fi
[ "$EDITOR_OK" = 1 ] && [ "$TPL_OK" = 1 ] && exit 0
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT; cd "$T"
curl -fsSL -o SUMS.txt "$BASE/SHA512-SUMS.txt" || echo "WARNING: checksum file not found, skipping verification"
verify() { [ -f SUMS.txt ] || return 0; grep " $1\$" SUMS.txt | sha512sum -c - ; }
if [ "$EDITOR_OK" = 0 ]; then
  echo "Downloading $EDITOR_ZIP ..."; curl -fSL -o "$EDITOR_ZIP" "$BASE/$EDITOR_ZIP"; verify "$EDITOR_ZIP"
  unzip -oq "$EDITOR_ZIP"; install -m 755 "Godot_v${TAG}_linux.x86_64" "$BIN/godot"
fi
if [ "$TPL_OK" = 0 ]; then
  echo "Downloading export templates (large) ..."; curl -fSL -o "$TPL_ZIP" "$BASE/$TPL_ZIP"; verify "$TPL_ZIP"
  unzip -oq "$TPL_ZIP"; mkdir -p "$TPL"; cp -a templates/. "$TPL/"
fi
"$BIN/godot" --version

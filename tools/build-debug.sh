#!/usr/bin/env bash
# Builds the debug APK. Same script runs in Codespaces and GitHub Actions.
set -euo pipefail
cd "$(dirname "$0")/.."; export PATH="$HOME/.local/bin:$PATH"
KS="$HOME/.android/debug.keystore"
if [ ! -f "$KS" ]; then
  mkdir -p "$HOME/.android"
  keytool -genkeypair -keystore "$KS" -storepass android -alias androiddebugkey -keypass android \
    -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Android Debug,O=Android,C=US" >/dev/null
fi
export GODOT_ANDROID_KEYSTORE_DEBUG_PATH="$KS" GODOT_ANDROID_KEYSTORE_DEBUG_USER=androiddebugkey GODOT_ANDROID_KEYSTORE_DEBUG_PASSWORD=android
OUT=build/talking-pet-debug.apk; mkdir -p build; rm -f "$OUT"
timeout 300 godot --headless --path . --import > build/import.log 2>&1 || true
godot --headless --path . --export-debug "Android Debug" "$OUT" 2>&1 | tee build/export.log
[ -s "$OUT" ] || { echo "APK was NOT created - read build/export.log"; exit 1; }
ls -lh "$OUT"; echo "APK ready: $OUT"

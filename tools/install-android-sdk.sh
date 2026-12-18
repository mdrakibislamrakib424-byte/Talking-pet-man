#!/usr/bin/env bash
# Installs Android SDK pieces needed to export a debug APK (no NDK needed yet).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"; source "$ROOT/tools/versions.env"
SDK="$HOME/android-sdk"
if [ ! -x "$SDK/cmdline-tools/latest/bin/sdkmanager" ]; then
  T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
  curl -fSL -o "$T/cl.zip" "https://dl.google.com/android/repository/${CMDLINE_TOOLS_ZIP}"
  unzip -oq "$T/cl.zip" -d "$T"; mkdir -p "$SDK/cmdline-tools"; rm -rf "$SDK/cmdline-tools/latest"
  mv "$T/cmdline-tools" "$SDK/cmdline-tools/latest"
fi
SM="$SDK/cmdline-tools/latest/bin/sdkmanager"
set +o pipefail; yes | "$SM" --sdk_root="$SDK" --licenses >/dev/null 2>&1 || true; set -o pipefail
"$SM" --sdk_root="$SDK" "platform-tools" "build-tools;${ANDROID_BUILD_TOOLS}" "platforms;${ANDROID_PLATFORM}"
echo "Android SDK ready at $SDK"

#!/usr/bin/env bash
# Tells Godot where the Android SDK and Java are (editor settings).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"; source "$ROOT/tools/versions.env"
SDK="$HOME/android-sdk"
JAVA_BIN="$(readlink -f "$(command -v java)")"; JAVA_HOME_DIR="$(dirname "$(dirname "$JAVA_BIN")")"
MM="$(echo "$GODOT_VERSION" | cut -d. -f1-2)"
mkdir -p "$HOME/.config/godot"
for f in "editor_settings-4.tres" "editor_settings-${MM}.tres"; do
cat > "$HOME/.config/godot/$f" <<EOT
[gd_resource type="EditorSettings" format=3]

[resource]
export/android/android_sdk_path = "$SDK"
export/android/java_sdk_path = "$JAVA_HOME_DIR"
EOT
done
echo "Godot Android settings written (SDK=$SDK, JAVA=$JAVA_HOME_DIR)"

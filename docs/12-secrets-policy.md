# 12 - Secrets Policy
1. Never commit: keystores (.keystore/.jks), passwords, API keys, .env files.
   `.gitignore` and `tools/check-repo.sh` block/flag these.
2. Release signing secrets live ONLY in GitHub -> Settings -> Secrets and variables -> Actions.
   (Names planned for Phase 14: ANDROID_KEYSTORE_BASE64, ANDROID_KEYSTORE_PASSWORD,
   ANDROID_KEY_ALIAS, ANDROID_KEY_PASSWORD.)
3. Keep an OFFLINE backup of the release keystore and its passwords (password manager +
   second safe copy). If lost, you cannot update the published app.
4. The Debug keystore (`~/.android/debug.keystore`, password `android`) is public knowledge
   and is NOT a secret; never use it for release.
5. If a secret is ever committed: treat it as leaked, rotate it, and remove it from history.

# 11 - Phase 02 Setup Guide (phone-first)

## A. Make the repo PRIVATE
GitHub repo -> Settings -> scroll to bottom "Danger Zone" -> Change visibility -> Private.
(Public repos show your docs/code to everyone.)

## B. Branch discipline
- `main` = always working. `develop` = daily work.
- Create `develop`: repo home -> branch dropdown -> type `develop` -> Create branch.
- Work in `develop`, then open a Pull Request into `main` after checks are green.
- Protection rules: Settings -> Branches (or Rules -> Rulesets) -> require pull request and
  status checks. NOTE: on a free PRIVATE repo these rules may be unavailable; then follow
  the same discipline manually.

## C. Install the Phase 02 files
1. Upload `talking-pet-game-phase02.zip` to the repo root (Add file -> Upload files).
2. Open Codespace (Code -> Codespaces -> Create) and paste the install command from chat.

## D. Check the pipeline
1. Terminal: `bash tools/validate-godot.sh` -> must end with "Godot validation passed."
2. Terminal: `bash tools/build-debug.sh` -> creates build/talking-pet-debug.apk
3. GitHub -> Actions tab -> both workflows must be green.
4. Actions -> "Android Debug Build" run -> Artifacts -> download `talking-pet-debug-apk`
   (zip) -> extract -> install the .apk (allow "Install unknown apps" for your browser/files app).
5. Open the app, tap the orange capsule: label changes to "Hello! (taps: 1)" and it squishes.

## E. If something fails
Copy the red error lines (or build-logs artifact) and send them. Do not guess-edit workflows.

## F. Notes
- Debug APK is for testing only (Play Store needs a signed AAB - Phase 14).
- Package name `com.rakib.talkingpet` can be changed NOW; after Play release it is permanent.
- Free private repos have monthly Actions minutes. Cache is used to save time.
- Git LFS free storage/bandwidth is limited; keep large assets small.

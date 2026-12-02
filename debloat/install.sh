#!/bin/bash
#
# Remove preinstalled Apple apps listed in debloat/apps and turn off system
# services we don't use. Idempotent: safe to run on every `script/install`.
#
# Built-in apps under /System/Applications live on the sealed system volume and
# can't be deleted, so for those we only disable the background services.
#
# Preview without changing anything:  DRY_RUN=1 debloat/install.sh

set -e

DIR="$(cd "$(dirname "$0")" && pwd)"
UID_NUM="$(id -u)"

run() {
  if [ -n "$DRY_RUN" ]; then
    echo "  would run: $*"
  else
    "$@"
  fi
}

# --- Apps --------------------------------------------------------------------

wanted=()
while IFS= read -r line; do
  id="${line%%#*}"
  id="$(echo "$id" | tr -d '[:space:]')"
  [ -n "$id" ] && wanted+=("$id")
done < "$DIR/apps"

# Extra data an app leaves behind outside its bundle.
extras_for() {
  case "$1" in
    com.apple.garageband10)
      echo "/Library/Application Support/GarageBand"
      echo "/Library/Audio/Apple Loops"
      echo "/Library/Audio/Apple Loops Index"
      ;;
  esac
}

for app in /Applications/*.app; do
  [ -d "$app" ] && [ ! -L "$app" ] || continue
  id="$(defaults read "$app/Contents/Info" CFBundleIdentifier 2>/dev/null)" || continue
  [[ " ${wanted[*]} " == *" $id "* ]] || continue

  # Only ever delete Apple's own apps, never something else that happens to match.
  case "$id" in
    com.apple.*) ;;
    *) echo "  skipped $app: $id is not an Apple bundle" >&2; continue ;;
  esac

  echo "  removing $(basename "$app") ($id)"
  run sudo rm -rf "$app"
done

# Leftover data, removed whether or not the app was still present.
for id in "${wanted[@]}"; do
  while IFS= read -r path; do
    [ -n "$path" ] && [ -e "$path" ] || continue
    echo "  removing $path"
    run sudo rm -rf "$path"
  done < <(extras_for "$id")
done

# --- Services ----------------------------------------------------------------

# Siri: assistant, menu bar item, "Hey Siri", and its agent.
run defaults write com.apple.assistant.support "Assistant Enabled" -bool false
run defaults write com.apple.Siri StatusMenuVisible -bool false
run defaults write com.apple.Siri VoiceTriggerUserEnabled -bool false
run launchctl disable "gui/$UID_NUM/com.apple.Siri.agent"

# Game Center: stop gamed now and keep it from starting at login.
run defaults write com.apple.gamed Disabled -bool true
run launchctl disable "gui/$UID_NUM/com.apple.gamed"
run launchctl bootout "gui/$UID_NUM/com.apple.gamed" 2>/dev/null || true

echo "› debloat done"
echo "  Apple Intelligence has no reliable scripted toggle; turn it off in"
echo "  System Settings > Apple Intelligence & Siri if you haven't."

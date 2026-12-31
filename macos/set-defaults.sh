#!/usr/bin/env bash
#
# Sets reasonable macOS defaults.
#
# Or, in other words, set shit how I like in macOS.
#
# The original idea (and a couple settings) were grabbed from:
#   https://github.com/mathiasbynens/dotfiles/blob/master/.macos
#
# Run ./set-defaults.sh and you'll be good to go.

set -e

# Disable press-and-hold for keys in favor of key repeat.
defaults write -g ApplePressAndHoldEnabled -bool false

# Use AirDrop over every interface. srsly this should be a default.
defaults write com.apple.NetworkBrowser BrowseAllInterfaces 1

# Always open everything in Finder's list view. This is important.
defaults write com.apple.Finder FXPreferredViewStyle Nlsv

# Show hidden files in Finder.
defaults write com.apple.finder AppleShowAllFiles -bool true

# Show the ~/Library folder.
chflags nohidden ~/Library

# Set a really fast key repeat.
defaults write NSGlobalDomain KeyRepeat -int 1
# Short delay before repeat starts (omamac).
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# 24-hour clock.
defaults write NSGlobalDomain AppleICUForce24HourTime -bool true

# Set the Finder prefs for showing a few different volumes on the Desktop.
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool true
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool true

# Run the screensaver if we're in the bottom-left hot corner.
defaults write com.apple.dock wvous-bl-corner -int 5
defaults write com.apple.dock wvous-bl-modifier -int 0

# Hide Safari's bookmark bar.
defaults write com.apple.Safari.plist ShowFavoritesBar -bool false

# Show the macOS menu bar while SketchyBar is off (to hide it again, set
# this and the osascript value below to true).
defaults write NSGlobalDomain _HIHideMenuBar -bool false
defaults write NSGlobalDomain AppleMenuBarVisibleInFullscreen -bool false
# The defaults above only apply at next login; apply the menu bar setting now.
osascript -e 'tell application "System Events" to set autohide menu bar of dock preferences to false' \
  || echo "  [!!] Could not show the menu bar now; log out and back in to apply" >&2

# Set up Safari for development.
defaults write com.apple.Safari.SandboxBroker ShowDevelopMenu -bool true
defaults write com.apple.Safari.plist IncludeDevelopMenu -bool true
defaults write com.apple.Safari.plist WebKitDeveloperExtrasEnabledPreferenceKey -bool true
defaults write com.apple.Safari.plist "com.apple.Safari.ContentPageGroupIdentifier.WebKit2DeveloperExtrasEnabled" -bool true
defaults write NSGlobalDomain WebKitDeveloperExtras -bool true

# Set dark mode.
defaults write -g AppleInterfaceStyle -string "Dark"

# Enable reduce transparency for better performance and readability.
defaults write com.apple.Accessibility EnhancedBackgroundContrastEnabled -bool true

# Set wallpaper tint mode to tinted (for liquid glass effect in macOS Sequoia/Tahoe).
defaults write -g AppleReduceDesktopTinting -bool false

# Remove widgets from the desktop.
defaults write com.apple.WindowManager StandardHideWidgets -bool true

# Don't click the wallpaper to reveal the desktop (Omarchy/omamac).
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false

# Don't rearrange Spaces by most recent use; keeps AeroSpace workspaces stable.
defaults write com.apple.dock mru-spaces -bool false

# Dock contents and auto-hide live in debloat/install.sh.

# Disable default apps from launching at startup.
# Needs Automation permission for System Events; if it's denied or times out,
# warn instead of aborting the rest of the script under `set -e`.
osascript -e 'tell application "System Events" to delete every login item' \
  || echo "  [!!] Could not clear login items (grant Automation access to your terminal for System Events)" >&2

# Xcode: Vim key bindings (Settings > Text Editing > Editing > Vim Mode).
defaults write com.apple.dt.Xcode KeyBindingsMode -string Vi

# Disable macOS startup sound.
sudo nvram StartupMute=%01

# Suppress the "Last login" banner in new terminals.
touch "$HOME/.hushlogin"

# Restart the Dock so the Dock settings above (hot corner, Spaces) take effect.
killall Dock || true

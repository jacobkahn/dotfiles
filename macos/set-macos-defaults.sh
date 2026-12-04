#!/bin/sh

# Disable press-and-hold for keys in favor of key repeat.
defaults write -g ApplePressAndHoldEnabled -bool false

# Always open everything in Finder's list view. This is important.
defaults write com.apple.finder FXPreferredViewStyle Nlsv

# Show the ~/Library folder.
chflags nohidden ~/Library

# Set a really fast key repeat.
defaults write NSGlobalDomain KeyRepeat -int 1
defaults write NSGlobalDomain InitialKeyRepeat -int 25

# Leave Ctrl+arrows to apps (e.g. word movement in zsh, paragraph movement in
# Emacs): turn off their Mission Control, Application windows, and
# Spaces left/right shortcuts. Pairs are "shortcut-id key-code".
for hotkey in "32 126" "33 125" "79 123" "81 124"
do
  set -- $hotkey
  defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add "$1" \
    "<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>65535</integer><integer>$2</integer><integer>8650752</integer></array><key>type</key><string>standard</string></dict></dict>"
done
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u

# Set the Finder prefs for showing a few different volumes on the Desktop.
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool true
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool true

# Require password immediately after sleep or screen saver begins
defaults write com.apple.screensaver askForPassword -int 1
defaults write com.apple.screensaver askForPasswordDelay -int 0

# Caps Lock as Control on every keyboard, via a LaunchAgent that reapplies
# it at login. (System Settings' Modifier Keys will still say "No Action".)
agent=~/Library/LaunchAgents/dotfiles.capslock-to-control.plist
mkdir -p ~/Library/LaunchAgents
cp "$(dirname "$0")/capslock-to-control.plist" "$agent"
launchctl bootout "gui/$(id -u)" "$agent" 2>/dev/null
launchctl bootstrap "gui/$(id -u)" "$agent"

# iTerm: make the dotfiles profile the default, and let terminal programs
# (e.g. Emacs in tmux) copy to the clipboard. iTerm rewrites its settings
# while running, so only when it isn't.
if ! pgrep -xq iTerm2
then
  profile="$(dirname "$0")/../iterm/Library/Application Support/iTerm2/DynamicProfiles/dotfiles.json"
  defaults write com.googlecode.iterm2 "Default Bookmark Guid" -string "$(plutil -extract Profiles.0.Guid raw "$profile")"
  defaults write com.googlecode.iterm2 AllowClipboardAccess -bool true
fi

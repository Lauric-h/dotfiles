#!/bin/bash
# macOS preferences (user-level only, no sudo). Re-runs when this file changes.

osascript -e 'tell application "System Settings" to quit'

# Keyboard: fast repeat
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Trackpad/mouse: disable "natural" scrolling
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

# Free ⌘Space for Tinycast: disable Spotlight shortcut
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 \
  '{ enabled = 0; value = { parameters = (32, 49, 1048576); type = standard; }; }'
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u

# Finder
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# Dock
defaults write com.apple.dock tilesize -int 36
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-time-modifier -float 0

killall Dock Finder 2>/dev/null || true

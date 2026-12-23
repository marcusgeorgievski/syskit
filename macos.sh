#!/usr/bin/env bash
# macOS settings. Safe to re-run. Edit values to taste; comment out lines you don't want.
# Find more keys: `defaults read com.apple.dock` (or change a setting and diff `defaults read` output)
set -euo pipefail

# ── Dock ─────────────────────────────────────────────────────
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock tilesize -int 31
defaults write com.apple.dock show-recents -bool false       # no "recent apps" section
defaults write com.apple.dock mru-spaces -bool false         # don't reorder Spaces by use

# ── Finder ───────────────────────────────────────────────────
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowPathbar -bool false
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"   # list view
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"   # search current folder
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true   # no .DS_Store on network drives
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true       # ...or USB drives

# ── Keyboard ─────────────────────────────────────────────────
defaults write NSGlobalDomain KeyRepeat -int 2               # fast repeat
defaults write NSGlobalDomain InitialKeyRepeat -int 15       # short delay before repeat
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false   # hold key = repeat, not accent popup

# ── Trackpad ─────────────────────────────────────────────────
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true  # tap to click
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# ── Screenshots ──────────────────────────────────────────────
mkdir -p "$HOME/Desktop/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Desktop/Screenshots"
defaults write com.apple.screencapture disable-shadow -bool true

# Apply
killall Dock Finder SystemUIServer 2>/dev/null || true
echo "Done. Some settings (keyboard, trackpad) need a logout to take effect."

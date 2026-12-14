# ==============================================================================
# macOS Setup Brewfile
# Usage:
#   Install everything:   brew bundle --file=~/dotfiles/Brewfile
#   Check drift/missing:  brew bundle check --file=~/dotfiles/Brewfile
#   Cleanup unlisted:     brew bundle cleanup --file=~/dotfiles/Brewfile
# ==============================================================================

# ------------------------------------------------------------------------------
# Taps (Third-party repositories)
# ------------------------------------------------------------------------------
tap "darrylmorley/whatcable"

# ------------------------------------------------------------------------------
# Phase 1: Package Managers & Core CLI
# (Note: Homebrew itself must be installed before running `brew bundle`)
# ------------------------------------------------------------------------------
brew "git"
brew "gh"
brew "mise"
brew "uv"
brew "mas" # Enables automated Mac App Store installs below

# ------------------------------------------------------------------------------
# Phase 2: Security, Package Inspection & Archive Tools
# ------------------------------------------------------------------------------
cask "suspicious-package"
cask "protonvpn"
cask "macpacker"
cask "keka"

# ------------------------------------------------------------------------------
# Phase 3: System Utilities, Input & Hardware Tools
# ------------------------------------------------------------------------------
cask "raycast"
cask "chatgpt"
cask "vorssaint"
cask "karabiner-elements"
cask "appcleaner"
cask "daisydisk"
cask "aldente"
cask "macs-fan-control"
cask "onyx"
cask "darrylmorley/whatcable/whatcable"
cask "iina"

# ------------------------------------------------------------------------------
# Phase 4: Browsers
# ------------------------------------------------------------------------------
cask "firefox"
cask "zen"
cask "google-chrome"

# ------------------------------------------------------------------------------
# Phase 5: Productivity & Notes
# ------------------------------------------------------------------------------
cask "microsoft-office" # Word, PowerPoint, Excel
cask "obsidian"
cask "notion"
cask "photocraft"
cask "filmcraft"
cask "pdfcraft"
cask "effectcraft"

# ------------------------------------------------------------------------------
# Phase 6: Development & Game Engines
# ------------------------------------------------------------------------------
cask "visual-studio-code"
cask "godot"
cask "unity-hub"

# ------------------------------------------------------------------------------
# Phase 7: Virtualization, Game Launchers & Emulators
# ------------------------------------------------------------------------------
cask "vmware-fusion"
cask "heroic"
cask "pcsx2"
cask "dolphin"

# ------------------------------------------------------------------------------
# Phase 8: Games & Launchers
# ------------------------------------------------------------------------------
cask "discord"
cask "steam"
cask "epic-games"
cask "roblox"
cask "prismlauncher"
cask "modrinth"
cask "curseforge"

# ------------------------------------------------------------------------------
# Mac App Store Apps (Requires signing into the App Store app first)
# ------------------------------------------------------------------------------
mas "Goodnotes", id: 1444383602
mas "Mactracker", id: 430255202
# ==============================================================================
# macOS Setup Brewfile
# Usage:
#   Install everything:   brew bundle --file=~/Brewfile
#   Check drift/missing:  brew bundle check --file=~/Brewfile
#   Cleanup unlisted:     brew bundle cleanup --file=~/Brewfile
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
cask "betterzip"

# ------------------------------------------------------------------------------
# Phase 3: System Utilities, Input & Hardware Tools
# ------------------------------------------------------------------------------
cask "raycast"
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
# Phase 4: Browsers (Main & Uni)
# ------------------------------------------------------------------------------
cask "firefox"
cask "zen"
cask "google-chrome" # Check uni portal for custom Secure Exam builds/profiles

# ------------------------------------------------------------------------------
# Phase 5: Productivity, Notes & AI Clients
# ------------------------------------------------------------------------------
cask "microsoft-office" # Word, PowerPoint, Excel
cask "obsidian"
cask "notion"
cask "chatgpt"
cask "claude"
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
# Phase 7: Virtualization, Translation Layers & Emulators
# ------------------------------------------------------------------------------
cask "parallels"
cask "vmware-fusion"
cask "crossover"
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

# ------------------------------------------------------------------------------
# Manual Post-Install Checklist (Not packaged in Homebrew / MAS)
# ------------------------------------------------------------------------------
# - Gemini: Open https://gemini.google.com in Safari -> File -> Add to Dock
# - AutoClicker: Download release from https://github.com/othyn/macos-auto-clicker/releases
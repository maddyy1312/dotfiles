# macOS Dotfiles & App Setup

Automated macOS environment setup using Homebrew (`Brewfile`), `mise`, `uv`, and `bootstrap.sh`.

## Fresh Mac Setup

1. Install Xcode Command Line Tools:
   ```bash
   xcode-select --install
   ```
2. Sign in to the **Mac App Store** (required for `mas` apps in the `Brewfile`).
3. Clone this repo and run the bootstrap script:
   ```bash
   git clone https://github.com/maddyy1312/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   chmod +x bootstrap.sh weekly-update.sh
   ./bootstrap.sh
   ```

## Application Inventory

### Step 1: CLI Tools & Runtimes (0.65 GB)
| Application | Description | Website | GitHub |
| :--- | :--- | :--- | :--- |
| **Homebrew** | macOS package manager | [brew.sh](https://brew.sh) | [Homebrew/brew](https://github.com/Homebrew/brew) |
| **Git** | Distributed version control | [git-scm.com](https://git-scm.com) | [git/git](https://github.com/git/git) |
| **GitHub CLI (`gh`)** | Official GitHub terminal tool | [cli.github.com](https://cli.github.com) | [cli/cli](https://github.com/cli/cli) |
| **mise** | Polyglot runtime & Java version manager (Temurin 8, 16, 17, 21, 25) | [mise.jdx.dev](https://mise.jdx.dev) | [jdx/mise](https://github.com/jdx/mise) |
| **uv** | Fast Python package & project manager | [docs.astral.sh/uv](https://docs.astral.sh/uv) | [astral-sh/uv](https://github.com/astral-sh/uv) |
| **mas** | Mac App Store CLI | — | [mas-cli/mas](https://github.com/mas-cli/mas) |

### Step 2: Browsers (0.95 GB)
| Application | Description | Website | GitHub |
| :--- | :--- | :--- | :--- |
| **Firefox** | Privacy-focused web browser | [mozilla.org/firefox](https://www.mozilla.org/firefox/) | — |
| **Zen Browser** | Minimalist Firefox-based browser | [zen-browser.app](https://zen-browser.app) | [zen-browser/desktop](https://github.com/zen-browser/desktop) |
| **Google Chrome** | Chromium web browser | [google.com/chrome](https://www.google.com/chrome/) | — |

### Step 3: Productivity & Notes (3.85 GB)
| Application | Description | Website | GitHub |
| :--- | :--- | :--- | :--- |
| **Microsoft Office** | Word, Excel, PowerPoint suite | [microsoft.com](https://www.microsoft.com/microsoft-365) | — |
| **Notion** | Connected workspace & docs | [notion.so](https://www.notion.so) | — |
| **Obsidian** | Local-first Markdown knowledge base | [obsidian.md](https://obsidian.md) | — |
| **Goodnotes** | Digital notebooks & PDF annotation | [goodnotes.com](https://www.goodnotes.com) | — |

### Step 4: System Utilities, Security & Hardware Tools (1.45 GB)
| Application | Description | Website | GitHub |
| :--- | :--- | :--- | :--- |
| **Raycast** | Extensible launcher & productivity tool | [raycast.com](https://www.raycast.com) | [raycast/extensions](https://github.com/raycast/extensions) |
| **ChatGPT** | Official desktop AI assistant | [chatgpt.com](https://chatgpt.com) | — |
| **Karabiner-Elements** | Keyboard customizer & remapper | [karabiner-elements.pqrs.org](https://karabiner-elements.pqrs.org) | [pqrs-org/Karabiner-Elements](https://github.com/pqrs-org/Karabiner-Elements) |
| **AppCleaner** | Thorough app uninstaller | [freemacsoft.net/appcleaner](https://freemacsoft.net/appcleaner/) | — |
| **AlDente** | MacBook battery charge limiter | [apphousekitchen.com](https://apphousekitchen.com) | [AppHouseKitchen/AlDente-Charge-Limiter](https://github.com/AppHouseKitchen/AlDente-Charge-Limiter) |
| **Macs Fan Control** | Fan speed & temperature monitor | [crystalidea.com](https://crystalidea.com/macs-fan-control) | — |
| **OnyX** | macOS maintenance & system utility | [titanium-software.fr](https://www.titanium-software.fr/en/onyx.html) | — |
| **DaisyDisk** | Visual disk space analyzer | [daisydiskapp.com](https://daisydiskapp.com) | — |
| **Suspicious Package** | macOS installer `.pkg` inspector | [mothersruin.com](https://www.mothersruin.com/software/SuspiciousPackage/) | — |
| **MacPacker** | Lightweight archive previewer & extractor | [macpacker.app](https://macpacker.app) | [sarensw/MacPacker](https://github.com/sarensw/MacPacker) |
| **Keka** | File archiver & compressor | [keka.io](https://www.keka.io) | [aonez/Keka](https://github.com/aonez/Keka) |
| **Mactracker** | Apple hardware & OS specs database | [mactracker.ca](https://mactracker.ca) | — |
| **WhatCable** | Cable & port specification reference | [whatcable.com](https://whatcable.com) | — |
| **Vorssaint** | macOS utility tool | — | — |
| **ProtonVPN** | Encrypted VPN client | [protonvpn.com](https://protonvpn.com) | [ProtonVPN](https://github.com/ProtonVPN) |

### Step 5: Media & Creative Suite (1.35 GB)
| Application | Description | Website | GitHub |
| :--- | :--- | :--- | :--- |
| **IINA** | Modern macOS media player | [iina.io](https://iina.io) | [iina/iina](https://github.com/iina/iina) |
| **PhotoCraft** | Open-source image editor | — | — |
| **FilmCraft** | Open-source video editor | — | — |
| **PdfCraft** | Open-source PDF editor | — | — |
| **EffectCraft** | Open-source visual effects tool | — | — |

### Step 6: Development & Virtualization (4.85 GB)
| Application | Description | Website | GitHub |
| :--- | :--- | :--- | :--- |
| **Visual Studio Code** | Extensible code editor | [code.visualstudio.com](https://code.visualstudio.com) | [microsoft/vscode](https://github.com/microsoft/vscode) |
| **Godot** | Open-source 2D/3D game engine | [godotengine.org](https://godotengine.org) | [godotengine/godot](https://github.com/godotengine/godot) |
| **Unity Hub** | Unity engine version & project manager | [unity.com](https://unity.com) | — |
| **VMware Fusion** | Virtual machine hypervisor | [vmware.com](https://www.vmware.com/products/desktop-hypervisor/workstation-and-fusion) | — |

### Step 7: Gaming & Emulation (5.85 GB)
| Application | Description | Website | GitHub |
| :--- | :--- | :--- | :--- |
| **Steam** | PC & Mac digital game store | [store.steampowered.com](https://store.steampowered.com) | — |
| **Epic Games Launcher** | Epic Games store & launcher | [store.epicgames.com](https://store.epicgames.com) | — |
| **Heroic Games Launcher** | Open-source GOG/Epic/Amazon launcher | [heroicgameslauncher.com](https://heroicgameslauncher.com) | [Heroic-Games-Launcher/HeroicGamesLauncher](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher) |
| **Discord** | Voice, video & text chat | [discord.com](https://discord.com) | — |
| **Prism Launcher** | Custom open-source Minecraft launcher | [prismlauncher.org](https://prismlauncher.org) | [PrismLauncher/PrismLauncher](https://github.com/PrismLauncher/PrismLauncher) |
| **Modrinth App** | Open-source Minecraft mod manager | [modrinth.com](https://modrinth.com/app) | [modrinth/code](https://github.com/modrinth/code) |
| **CurseForge** | Mod manager for Minecraft & games | [curseforge.com](https://www.curseforge.com) | — |
| **PCSX2** | PlayStation 2 emulator | [pcsx2.net](https://pcsx2.net) | [PCSX2/pcsx2](https://github.com/PCSX2/pcsx2) |
| **Dolphin** | GameCube & Wii emulator | [dolphin-emu.org](https://dolphin-emu.org) | [dolphin-emu/dolphin](https://github.com/dolphin-emu/dolphin) |
| **Roblox** | Online game platform | [roblox.com](https://www.roblox.com) | — |

### Step 8: Storage Summary
**18.95 GB Total File Size**

## Maintenance & Weekly Automation

`bootstrap.sh` automatically installs and enables a `launchd` user agent (`com.maddyy1312.weekly-maintenance`) that runs `weekly-update.sh` every **Sunday at 10:00 AM** (and catches up upon wake if asleep) to upgrade Homebrew formulae/casks, Eclipse Temurin Java builds via `mise`, Python tools via `uv`, and clean old caches.

- **Run maintenance manually anytime:**
  ```bash
  ~/dotfiles/weekly-update.sh
  ```
- **Sync newly installed Brew packages back into `Brewfile`:**
  ```bash
  brew bundle dump --force --describe --file=~/dotfiles/Brewfile
  ```
- **Verify all listed packages are installed:**
  ```bash
  brew bundle check --file=~/dotfiles/Brewfile
  ```

## Paid Programs (Excluded from Dotfiles)

| Application | Purpose | Website |
| :--- | :--- | :--- |
| **Parallels Desktop** | Commercial Windows/Linux virtualization for Apple Silicon | [parallels.com](https://www.parallels.com) |
| **CrossOver** | Run Windows apps/games on macOS without a full VM | [codeweavers.com/crossover](https://www.codeweavers.com/crossover) |
| **BetterZip** | Commercial archive manager & preset automation tool | [macitbetter.com](https://macitbetter.com) |

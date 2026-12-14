# macOS Dotfiles & App Setup

Automated macOS environment setup using Homebrew (`Brewfile`), `mise`, `uv`, and `bootstrap.sh`, along with a complete list of applications, repository links, and fresh install storage estimates.

## Fresh Mac Setup

1. **Install Xcode Command Line Tools:**
   ```bash
   xcode-select --install
   ```

2. **Sign in to the Mac App Store** (required for `mas` apps in the `Brewfile`, such as Goodnotes and Mactracker).

3. **Clone this repository and run the bootstrap script:**
   ```bash
   git clone https://github.com/maddyy1312/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   chmod +x bootstrap.sh weekly-update.sh
   ./bootstrap.sh
   ```

## Maintenance & Weekly Automation

`bootstrap.sh` automatically installs and enables a `launchd` user agent (`com.maddyy1312.weekly-maintenance`) that runs `weekly-update.sh` every **Sunday at 10:00 AM** (and catches up upon wake if asleep) to upgrade Homebrew formulae/casks, Eclipse Temurin Java builds via `mise` (8, 16, 17, 21, and 25), Python tools via `uv`, and clean old caches.

* **Run weekly maintenance manually anytime:**
  ```bash
  ~/dotfiles/weekly-update.sh
  ```

* **Sync newly installed Brew packages back into `Brewfile`:**
  ```bash
  brew bundle dump --force --describe --file=~/dotfiles/Brewfile
  ```

* **Verify all listed packages are installed:**
  ```bash
  brew bundle check --file=~/dotfiles/Brewfile
  ```

* **Remove packages not listed in `Brewfile` (dry run first):**
  ```bash
  brew bundle cleanup --file=~/dotfiles/Brewfile
  ```

## Application List & Size Estimates

**18.95 GB Total File Size**

### Step 1: Package Managers & Core CLI (750 MB)

| Application / Tool | Website | GitHub Repository | Size |
| :--- | :--- | :--- | :--- |
| **Homebrew (`brew`)** | [brew.sh](https://brew.sh/) | [Homebrew/brew](https://github.com/Homebrew/brew) | 450 MB |
| **Git (`git`)** | [git-scm.com](https://git-scm.com/) | [git/git](https://github.com/git/git) | 60 MB |
| **GitHub CLI (`gh`)** | [cli.github.com](https://cli.github.com/) | [cli/cli](https://github.com/cli/cli) | 45 MB |
| **mise** | [mise.jdx.dev](https://mise.jdx.dev/) | [jdx/mise](https://github.com/jdx/mise) | 35 MB |
| **uv** | [docs.astral.sh/uv](https://docs.astral.sh/uv/) | [astral-sh/uv](https://github.com/astral-sh/uv) | 35 MB |
| **mas** | — | [mas-cli/mas](https://github.com/mas-cli/mas) | 10 MB |
| *Xcode Command Line Tools* | [developer.apple.com](https://developer.apple.com/xcode/) | *Closed source* | (1.2 GB) |

### Step 2: Security, Package Inspection & Archive Tools (415 MB)

| Application | Website | GitHub Repository | Size |
| :--- | :--- | :--- | :--- |
| **Suspicious Package** | [mothersruin.com/software/SuspiciousPackage](https://mothersruin.com/software/SuspiciousPackage/) | *Closed source* | 35 MB |
| **ProtonVPN** | [protonvpn.com](https://protonvpn.com/) | [ProtonVPN/ios-mac-app](https://github.com/ProtonVPN/ios-mac-app) | 260 MB |
| **MacPacker** | [macpacker.app](https://macpacker.app/) | [MacPacker/MacPacker](https://github.com/MacPacker/MacPacker) | 25 MB |
| **Keka** | [keka.io](https://www.keka.io/) | [aonez/Keka](https://github.com/aonez/Keka) | 95 MB |

### Step 3: System Utilities, Input & Hardware Tools (1.14 GB)

| Application | Website | GitHub Repository | Size |
| :--- | :--- | :--- | :--- |
| **Raycast** | [raycast.com](https://www.raycast.com/) | [raycast/extensions](https://github.com/raycast/extensions) | 180 MB |
| **ChatGPT** | [openai.com/chatgpt/desktop](https://openai.com/chatgpt/desktop/) | *Closed source* | 180 MB |
| **Vorssaint** | [vorssaint.com](https://vorssaint.com/) | [vorssaint/vorssaint-utils](https://github.com/vorssaint/vorssaint-utils) | 40 MB |
| **Karabiner-Elements** | [karabiner-elements.pqrs.org](https://karabiner-elements.pqrs.org/) | [pqrs-org/Karabiner-Elements](https://github.com/pqrs-org/Karabiner-Elements) | 65 MB |
| **AppCleaner** | [freemacsoft.net/appcleaner](https://freemacsoft.net/appcleaner/) | *Closed source* | 15 MB |
| **DaisyDisk** | [daisydiskapp.com](https://daisydiskapp.com/) | *Closed source* | 30 MB |
| **AlDente** | [apphousekitchen.com](https://apphousekitchen.com/) | [AppHouseKitchen/AlDente-Battery_Care_and_Monitoring](https://github.com/AppHouseKitchen/AlDente-Battery_Care_and_Monitoring) | 55 MB |
| **Macs Fan Control** | [crystalidea.com/macs-fan-control](https://crystalidea.com/macs-fan-control) | *Closed source* | 45 MB |
| **OnyX** | [titanium-software.fr/en/onyx.html](https://www.titanium-software.fr/en/onyx.html) | *Closed source* | 60 MB |
| **Mactracker** | [mactracker.ca](https://mactracker.ca/) | *Closed source* | 230 MB |
| **WhatCable** | [whatcable.uk](https://whatcable.uk/) | [darrylmorley/whatcable](https://github.com/darrylmorley/whatcable) | 20 MB |
| **IINA** | [iina.io](https://iina.io/) | [iina/iina](https://github.com/iina/iina) | 220 MB |

### Step 4: Browsers (1.26 GB)

| Application | Website | GitHub Repository | Size |
| :--- | :--- | :--- | :--- |
| **Firefox** | [mozilla.org/firefox](https://www.mozilla.org/firefox/) | [mozilla-firefox/firefox](https://github.com/mozilla-firefox/firefox) | 380 MB |
| **Zen Browser** | [zen-browser.app](https://zen-browser.app/) | [zen-browser/desktop](https://github.com/zen-browser/desktop) | 380 MB |
| **Google Chrome** | [google.com/chrome](https://www.google.com/chrome/) | *Closed source* | 500 MB |

### Step 5: Productivity & Notes (8.82 GB)

| Application | Website | GitHub Repository | Size |
| :--- | :--- | :--- | :--- |
| **Microsoft Word, PowerPoint, Excel** | [microsoft.com/microsoft-365/mac](https://www.microsoft.com/microsoft-365/mac) | *Closed source* | 6.5 GB |
| **Goodnotes** | [goodnotes.com](https://www.goodnotes.com/) | *Closed source* | 650 MB |
| **Obsidian** | [obsidian.md](https://obsidian.md/) | [obsidianmd](https://github.com/obsidianmd) | 320 MB |
| **Notion** | [notion.com/desktop](https://www.notion.com/desktop) | *Closed source* | 350 MB |
| **PhotoCraft** | [getartcraft.com/apps/photocraft](https://getartcraft.com/apps/photocraft) | [storytold/photocraft](https://github.com/storytold/photocraft) | 250 MB |
| **FilmCraft** | [getartcraft.com/apps/filmcraft](https://getartcraft.com/apps/filmcraft) | [storytold/filmcraft](https://github.com/storytold/filmcraft) | 250 MB |
| **PdfCraft** | [getartcraft.com/apps/pdfcraft](https://getartcraft.com/apps/pdfcraft) | [storytold/pdfcraft](https://github.com/storytold/pdfcraft) | 250 MB |
| **EffectCraft** | [getartcraft.com/apps/effectcraft](https://getartcraft.com/apps/effectcraft) | [storytold/effectcraft](https://github.com/storytold/effectcraft) | 250 MB |

### Step 6: Development & Game Engines (1.25 GB)

| Application | Website | GitHub Repository | Size |
| :--- | :--- | :--- | :--- |
| **Visual Studio Code** | [code.visualstudio.com](https://code.visualstudio.com/) | [microsoft/vscode](https://github.com/microsoft/vscode) | 550 MB |
| **Godot** | [godotengine.org](https://godotengine.org/) | [godotengine/godot](https://github.com/godotengine/godot) | 250 MB |
| **Unity (Unity Hub)** | [unity.com/download](https://unity.com/download) | [Unity-Technologies](https://github.com/Unity-Technologies) | 450 MB |

### Step 7: Virtualization, Game Launchers & Emulators (1.85 GB)

| Application | Website | GitHub Repository | Size |
| :--- | :--- | :--- | :--- |
| **VMware Fusion** | [vmware.com](https://www.vmware.com/products/desktop-hypervisor/workstation-and-fusion) | *Closed source* | 1.4 GB |
| **Heroic Games Launcher** | [heroicgameslauncher.com](https://heroicgameslauncher.com/) | [Heroic-Games-Launcher/HeroicGamesLauncher](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher) | 280 MB |
| **PCSX2** | [pcsx2.net](https://pcsx2.net/) | [PCSX2/pcsx2](https://github.com/PCSX2/pcsx2) | 110 MB |
| **Dolphin** | [dolphin-emu.org](https://dolphin-emu.org/) | [dolphin-emu/dolphin](https://github.com/dolphin-emu/dolphin) | 60 MB |

### Step 8: Games & Launchers (3.48 GB)

| Application | Website | GitHub Repository | Size |
| :--- | :--- | :--- | :--- |
| **Discord** | [discord.com/download](https://discord.com/download) | *Closed source* | 380 MB |
| **Steam** | [store.steampowered.com/about](https://store.steampowered.com/about/) | *Closed source* | 1.1 GB |
| **Epic Games Launcher** | [store.epicgames.com/download](https://store.epicgames.com/download) | *Closed source* | 950 MB |
| **Roblox** | [roblox.com/download](https://www.roblox.com/download) | *Closed source* | 350 MB |
| **Prism Launcher (Minecraft)** | [prismlauncher.org](https://prismlauncher.org/) | [PrismLauncher/PrismLauncher](https://github.com/PrismLauncher/PrismLauncher) | 120 MB |
| **Modrinth App (Minecraft)** | [modrinth.com/app](https://modrinth.com/app) | [modrinth/code](https://github.com/modrinth/code) | 280 MB |
| **CurseForge (Minecraft)** | [curseforge.com/download/app](https://www.curseforge.com/download/app) | *Closed source* | 300 MB |

---

## Paid Programs (Excluded from Dotfiles)

These paid applications are intentionally excluded from `Brewfile` and are only installed manually if a license is active:

| Application | Category | Website | Size |
| :--- | :--- | :--- | :--- |
| **BetterZip** | Archive Manager | [macitbetter.com](https://macitbetter.com/) | 95 MB |
| **Parallels Desktop** | Virtualization | [parallels.com/products/desktop](https://www.parallels.com/products/desktop/) | 900 MB |
| **CrossOver** | Windows Compatibility Layer | [codeweavers.com/crossover](https://www.codeweavers.com/crossover) | 1.5 GB |
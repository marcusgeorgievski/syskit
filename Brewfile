# Brewfile - everything Homebrew installs (CLI tools, apps, fonts, App Store apps)
#
#   brew bundle              install everything listed here (install.sh runs this)
#   brew bundle check        is everything installed?
#   brew bundle cleanup      list installed things NOT in this file (add --force to remove)
#   brew bundle dump --force --file=-   print what's currently installed
#
# Language runtimes (node, python, go, rust, pnpm) are NOT here: they are
# managed by mise -> dotfiles/.config/mise/config.toml

# ── Language tooling ─────────────────────────────────────────
brew "mise"                 # version manager for node/pnpm/python/go/rust
brew "uv"                   # python packages, venvs, scripts
brew "gcc"
brew "r"
brew "hadolint"             # Dockerfile linter

# ── Shell ────────────────────────────────────────────────────
brew "stow"                 # symlinks dotfiles/ into ~
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"
brew "zsh-you-should-use"
brew "tmux"
brew "tpm"                  # tmux plugin manager

# ── CLI utilities ────────────────────────────────────────────
brew "gh"                   # GitHub CLI (`gh auth login` sets up SSH)
brew "bat"                  # cat with syntax highlighting (used in fzf previews)
brew "eza"
brew "fd"
brew "fzf"
brew "ripgrep"
brew "jq"
brew "tree"
brew "wget"
brew "fswatch"
brew "fastfetch"
brew "helix"
brew "mas"                  # Mac App Store CLI (needed for `mas` lines below)

# ── Databases / AI ───────────────────────────────────────────
brew "postgresql@17"
brew "mysql"
brew "sqlite"
brew "ollama"

# ── Apps: browsers & communication ───────────────────────────
cask "google-chrome"
cask "brave-browser"
cask "discord"
cask "whatsapp"
cask "zoom"
cask "microsoft-teams"

# ── Apps: dev ────────────────────────────────────────────────
cask "ghostty"
cask "visual-studio-code"
cask "zed"
cask "sublime-text"
cask "jetbrains-toolbox"
cask "orbstack"             # Docker engine + CLI (replaces Docker Desktop)
cask "utm"
cask "wireshark-app"
cask "rstudio"
cask "claude"
cask "claude-code"

# ── Apps: productivity & utilities ───────────────────────────
cask "raycast"
# cask "aerospace"
cask "bitwarden"
cask "dropbox"
cask "appcleaner"
cask "screen-studio"
cask "wispr-flow"
cask "microsoft-word"
cask "microsoft-excel"
cask "microsoft-powerpoint"

# ── Apps: media & games ──────────────────────────────────────
cask "spotify"
cask "steam"
cask "crossover"
cask "dolphin"
cask "minecraft"

# ── Fonts ────────────────────────────────────────────────────
cask "font-jetbrains-mono-nerd-font"   # "JetBrainsMono NFM" (Ghostty, VS Code)
cask "font-computer-modern"

# ── App Store (must be signed in to the App Store first) ─────
mas "Magnet", id: 441258766
mas "Goodnotes", id: 1444383602
mas "MonitorControl Lite", id: 1595464182
mas "Horo", id: 1437226581
mas "Pages", id: 361309726
mas "Resident Evil 4", id: 6462360082

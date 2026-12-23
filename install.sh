#!/usr/bin/env bash
# syskit bootstrap: run on a fresh/reset Mac. Safe to re-run.
#
#   git clone https://github.com/marcusgeorgievski/syskit.git ~/syskit
#   ~/syskit/install.sh
#
# 1. Xcode Command Line Tools   2. Homebrew   3. Brewfile
# 4. oh-my-zsh                  5. stow dotfiles   6. mise languages
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
step() { printf '\n\033[1;34m==> %s\033[0m\n' "$1"; }
warn() { printf '\033[1;33m!! %s\033[0m\n' "$1"; }

# 1. Xcode Command Line Tools (git, compilers) ─────────────────
step "Xcode Command Line Tools"
if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  echo "Finish the installer dialog; waiting..."
  until xcode-select -p >/dev/null 2>&1; do sleep 5; done
fi

# 2. Homebrew ─────────────────────────────────────────────────
step "Homebrew"
if [[ ! -x /opt/homebrew/bin/brew ]]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# 3. Everything in the Brewfile ────────────────────────────────
step "brew bundle (this takes a while)"
echo "Tip: sign in to the App Store app first, or the 'mas' entries will fail (just re-run after)."
brew bundle --file="$DIR/Brewfile" || warn "Some Brewfile entries failed (see above). Re-run later to retry."

# 4. oh-my-zsh (keeps our .zshrc) ──────────────────────────────
step "oh-my-zsh"
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# 5. Dotfiles: symlink dotfiles/ into ~ ────────────────────────
step "stow dotfiles"
# Back up real files that would block stow (e.g. a default ~/.zshrc)
(cd "$DIR/dotfiles" && find . -type f ! -name .stow-local-ignore ! -name README.md ! -name .DS_Store) | while read -r f; do
  target="$HOME/${f#./}"
  # skip if missing, a link, or already the repo file (via a symlinked parent dir)
  if [[ -e "$target" && ! -L "$target" && ! "$target" -ef "$DIR/dotfiles/${f#./}" ]]; then
    warn "Backing up $target -> $target.bak"
    mv "$target" "$target.bak"
  fi
done
stow --restow --dir="$DIR" --target="$HOME" dotfiles

# 6. Languages via mise (~/.config/mise/config.toml) ──────────
step "mise install (node, pnpm, python, go, rust)"
mise install

step "Done. Next:"
cat <<'EOF'
  - Open a new terminal (or `exec zsh`)
  - gh auth login            # GitHub login + SSH key
  - ~/syskit/macos.sh        # macOS settings (Dock, Finder, keyboard, ...)
  - Open OrbStack once       # sets up docker
  - tmux: prefix (Ctrl-Space) + I to install tmux plugins
  - Rest of the manual checklist: lib/docs/do.md
EOF

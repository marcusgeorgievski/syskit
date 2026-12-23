# `syskit`

Personal Mac setup: one script to go from a fresh/reset Mac to a working machine.

## Quick start

```sh
git clone https://github.com/marcusgeorgievski/syskit.git ~/syskit   # prompts for Xcode tools if needed
~/syskit/install.sh    # Homebrew, Brewfile, oh-my-zsh, dotfiles, languages
~/syskit/macos.sh      # macOS settings
```

Then follow the manual checklist in [`lib/docs/do.md`](lib/docs/do.md).

## What manages what

| Thing | Managed by | Config | Activated in |
| --- | --- | --- | --- |
| CLI tools, apps, fonts, App Store apps | Homebrew | `Brewfile` | `zsh/tools.zsh` |
| node, npm, pnpm, python, go, rust | mise | `dotfiles/.config/mise/config.toml` | `zsh/tools.zsh` |
| Python venvs/packages | uv (per project `pyproject.toml`) | – | `zsh/tools.zsh` |
| TypeScript | per project: `pnpm add -D typescript` | `package.json` | – |
| Docker | OrbStack | – | `zsh/tools.zsh` |
| Dotfile symlinks | stow | `dotfiles/` → `~` | – |
| Shell framework, theme | oh-my-zsh | `zsh/oh-my-zsh.zsh` | `.zshrc` |
| zsh plugins | Homebrew | `zsh/plugins.zsh` | `.zshrc` |
| tmux plugins | tpm (Homebrew) | `dotfiles/.tmux.conf` | `prefix + I` |
| Terminal | Ghostty | `dotfiles/.config/ghostty/config` | – |
| macOS settings | `defaults` | `macos.sh` | – |

**Lost?** `which <cmd>` says where a command is coming from. Under `~/.local/share/mise` means mise, under `/opt/homebrew` means Homebrew. `mise ls` lists language versions.

### Common commands

```sh
mise use -g node@24       # change a global language version
mise use python@3.12      # pin a version for the current project
brew bundle --file ~/syskit/Brewfile   # install anything new added to the Brewfile
brew bundle cleanup --file ~/syskit/Brewfile   # list installed stuff not in the Brewfile
stow -R -t ~ -d ~/syskit dotfiles      # re-link dotfiles after adding/moving files
```

## Structure

```sh
syskit
├── install.sh        # bootstrap (safe to re-run)
├── macos.sh          # macOS defaults
├── Brewfile          # every Homebrew package, app, font, App Store app
│
├── dotfiles/         # stowed into ~ (each file appears at the same path under ~)
│   ├── .zshrc        # only sources zsh/*.zsh (lists what each file does)
│   ├── .gitconfig
│   ├── .tmux.conf
│   ├── .config/
│   │   ├── ghostty/config
│   │   └── mise/config.toml
│   └── zsh/
│       ├── tools.zsh       # PATH + tool activation (brew, mise, uv, orbstack, ...)
│       ├── oh-my-zsh.zsh   # oh-my-zsh config
│       ├── plugins.zsh     # Homebrew zsh plugins
│       ├── prompt.zsh      # prompt styling
│       ├── aliases.zsh
│       └── functions.zsh   # fzf/fd/rg helpers
│
└── lib/              # not stowed
    ├── blobs/        # Me.terminal, vscode-settings.json (reference copies)
    └── docs/         # do.md (manual checklist), github-ssh.md, applications.yaml
```

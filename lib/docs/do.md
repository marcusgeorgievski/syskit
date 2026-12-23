# MacBook Setup

## 1. Before the script

- Sign in to iCloud / App Store (so `mas` apps in the Brewfile install)
- Clone and run:

```sh
git clone https://github.com/marcusgeorgievski/syskit.git ~/syskit
~/syskit/install.sh   # do other things while it runs
~/syskit/macos.sh
```

## 2. After the script

- Open a new terminal
- `gh auth login` (SSH). See `github-ssh.md`
- Open OrbStack once (sets up `docker`)
- tmux: `Ctrl-Space` then `I` to install plugins
- Sign in: Chrome, Bitwarden, Dropbox, VS Code (Settings Sync), Raycast, JetBrains Toolbox
- Import `lib/blobs/Me.terminal` profile (if using Terminal.app)
- Manual apps: see `applications.yaml`

## 3. Settings not covered by `macos.sh`

- Device name
- Menu bar items
- Night Shift
- Wallpaper
- Add left fingerprint
- Desktop widgets (stocks, weather)
- Other Mac accounts (work, school)

## Raycast

- Aliases: c=clipboard, s=snippets, ss=settings, cmd+g=ghostty, ch=chrome, v=vscode
- AI

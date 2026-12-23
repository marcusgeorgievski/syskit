#!/usr/bin/env zsh
# PATH and tool activation. If a command comes from somewhere, it's set up here.

# Homebrew: CLI tools + apps (syskit/Brewfile)
eval "$(/opt/homebrew/bin/brew shellenv)"

# mise: node, npm, pnpm, python, go, rust (~/.config/mise/config.toml)
#   Adds the active versions to PATH and switches them per-directory on cd.
#   `mise ls` shows what's active; `which node` should point into ~/.local/share/mise.
eval "$(mise activate zsh)"

# uv: python venvs/packages (`uv init`, `uv add`, `uv run`, `uvx <tool>`)
#   Installed by Homebrew; uses the python from mise. Tools from `uv tool install` go here:
export PATH="$HOME/.local/bin:$PATH"

# PostgreSQL 17 (Homebrew, keg-only so not on PATH by default): psql, pg_dump, ...
#   Start server: `brew services start postgresql@17`
export PATH="/opt/homebrew/opt/postgresql@17/bin:$PATH"

# Docker: `docker` / `docker compose` CLI comes from OrbStack (open the app once first)
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

# JetBrains Toolbox shell scripts (idea, etc.)
export PATH="$PATH:$HOME/Library/Application Support/JetBrains/Toolbox/scripts"

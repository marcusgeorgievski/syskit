# ~/.zshrc -> syskit/dotfiles/.zshrc (via stow)
#
# Everything lives in ~/zsh/*.zsh. Where to look:
#
#   tools.zsh       PATH + tool activation: Homebrew, mise (node/npm/pnpm/python/go/rust), uv
#   oh-my-zsh.zsh   oh-my-zsh framework, theme, omz plugins
#   plugins.zsh     zsh plugins installed by Homebrew (autosuggestions, highlighting, ...)
#   prompt.zsh      prompt look
#   aliases.zsh     aliases
#   functions.zsh   fzf/fd/rg helper functions
#
# Which tool manages what: see the table in syskit/README.md.

source ~/zsh/tools.zsh
source ~/zsh/oh-my-zsh.zsh
source ~/zsh/plugins.zsh
source ~/zsh/prompt.zsh
source ~/zsh/aliases.zsh
source ~/zsh/functions.zsh

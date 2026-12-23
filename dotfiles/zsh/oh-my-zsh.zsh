# oh-my-zsh
export ZSH="$HOME/.oh-my-zsh" # path to your Oh My Zsh installation

# Theme disabled: the prompt is defined in prompt.zsh (based on robbyrussell).
# To go back to the stock theme, set ZSH_THEME="robbyrussell" and remove prompt.zsh from .zshrc.
ZSH_THEME=""

plugins=(
    colored-man-pages
    # git  # ~150 git aliases (gst, gp, ...); unused, and zsh-you-should-use would nag about them
)

source $ZSH/oh-my-zsh.sh

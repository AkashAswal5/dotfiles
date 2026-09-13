# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH
figlet -f slant -c "AgniVigil" | lolcat 

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
autoload -Uz compinit && compinit   

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-syntax-highlighting zsh-autosuggestions)
source ~/.oh-my-zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.oh-my-zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
# source ~/.oh-my-zsh/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh   

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
 export LANG=en_US.UTF-8
 export LC_ALL=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

# start SSH agent
# eval "$(ssh-agent -s)"
# add Keys
# ssh-add ~/.ssh/id_ed25519_personal
# ssh-add ~/.ssh/id_ed25519_office
# ssh-add --apple-use-keychain ~/.ssh/id_ed25519_personal
# ssh-add --apple-use-keychain ~/.ssh/id_ed25519_office

# vi mode
bindkey -v


# bindkey '^I' autosuggest-accept-or-complete
# # Optional styling
# ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"


# Yank to clipboard
function vi-yank-xclip {
  zle vi-yank
  echo "$CUTBUFFER" | pbcopy
}
zle -N vi-yank-xclip
bindkey -M vicmd 'y' vi-yank-xclip

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
alias v="nvim"
alias zs="zellij --layout ~/.config/zellij/my-dev-setup.kdl"
alias zc="zellij --layout compact"
alias zm="zellij --layout ~/.config/zellij/layouts/minimal.kdl"
alias ll="ls -latr"
# Accepting historical suggestion using shift + tab
bindkey '^[[Z' autosuggest-accept

# FZF
bindkey -s '^f' 'file=$(fzf) && [ -n "$file" ] && nvim "$file"\n'

# zoxide
eval "$(zoxide init zsh)"


# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
export PATH="$PATH:$HOME/go/bin"
export PATH="$PATH:$HOME/bin"
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# file=$(fzf) && [ -n "$file" ] && nvim "$file"  

export PATH="$PATH:$HOME/dev/scripts/"

# Set the format for timestamps in history (use %D for date, %T for time)
export HISTTIMEFORMAT="%F %T "
# alias tp='while sleep 1;do tput sc;tput cup 0 $(($(tput cols)-29));date;tput rc;done &'

alias temperature='curl wttr.in/bengaluru'

# curl cheat.sh/qutebrowser 
c() {
  curl -m 10 "https://cheat.sh/$1" | less 2>/dev/null || printf '%s\n' "[ERROR] Something broke"
}

tmpfiles() {
  nvim "$(mktemp /tmp/hahaha.XXXXX)"
}

# tmpfiles() {
#   local file
#   file=$(mktemp /tmp/hahaha.XXXXX)
#   nvim "$file"
#   rm -f "$file"
# }
#
#

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
# export PATH="/Users/akasha/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)
#

# System Script 
# source ~/dev/bash-scripts/system_script/*

# export NODE_EXTRA_CA_CERTS=$HOME/corporate-ca.pem
# export ANTHROPIC_MODEL="claude-sonnet-4-6"

export ANTHROPIC_BASE_URL=https://llm-gateway-prod.growwcorp.in/anthropic
export ANTHROPIC_API_KEY=""
export CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1
export ANTHROPIC_MODEL=claude-sonnet-5


export ORCA_SECURITY_PROJECT_KEY="pre-commit-scan"
export ORCA_SECURITY_API_TOKEN=""


# 1. Define the search function
fif() {
  local file
  file=$(rg --line-number --no-heading --smart-case "${1:-.}" | fzf \
    --delimiter : \
    --preview 'bat --color=always --highlight-line {2} {1} 2>/dev/null || head -n 100 {1}' \
    --preview-window 'up,60%,border-bottom,+{2}-10')
  
  if [ -n "$file" ]; then
    nvim "$(echo "$file" | cut -d: -f1)" +"$(echo "$file" | cut -d: -f2)"
  fi
}

# 2. Create a Zsh widget for the function
zle -N fif_widget fif

# 3. Bind the widget to Ctrl+G
bindkey '^A' fif_widget


export PATH="$HOME/.local/bin:$PATH"


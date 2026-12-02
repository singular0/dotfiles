# Plugins

if [[ "$OSTYPE" == "darwin"* ]]; then
  export ZINIT_HOME=/usr/local/opt/zinit
else
  export ZINIT_HOME=/usr/share/zinit
fi
source $ZINIT_HOME/zinit.zsh

zinit wait lucid light-mode for \
  atinit"ZINIT[COMPINIT_OPTS]=-C; zicompinit; zicdreplay" zdharma-continuum/fast-syntax-highlighting \
  atload"!_zsh_autosuggest_start" zsh-users/zsh-autosuggestions \
  blockf zsh-users/zsh-completions \
  OMZP::fzf \
  OMZP::zoxide \
  singular0/zsh-env-secrets \
  wintermi/zsh-brew \
  wintermi/zsh-mise \
  willghatch/zsh-saneopt

zinit ice pick"async.sh" src"pure.zsh"
zinit light sindresorhus/pure

export PATH="$HOME/.local/bin:$PATH"

# User preferences

export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=50000
export SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_EXPIRE_DUPS_FIRST HIST_FCNTL_LOCK

export LANG=en_US.UTF-8

# https://geoff.greer.fm/lscolors/
export LSCOLORS=exfxcxdxbxegedabagacad
export LS_COLORS="di=34:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43"

zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' menu select
bindkey '^[[Z' reverse-menu-complete

alias ls="ls --color"
alias claude-work='CLAUDE_CONFIG_DIR=$HOME/.claude-work claude'

if (( ${+commands[vim]} )); then
  export SUDO_EDITOR=vim
fi

export ENV_SECRETS_QUIET=1
export ENV_SECRETS=(
  "ANTHROPIC_API_KEY:anthropic_api_key"
  "OPENAI_API_KEY:openai_api_key"
  "OPENROUTER_API_KEY:openrouter_api_key"
  "TAVILY_API_KEY:tavily_api_key"
  "BUZZ_PRIVATE_KEY:buzz_private_key"
)

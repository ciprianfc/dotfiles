# Fuzzy finder keybindings (Ctrl+R, Ctrl+T, Alt+C)
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

# Node.js auto-switching on `cd` (.nvmrc / .node-version)
if command -v fnm >/dev/null 2>&1; then
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

# Automatic per-directory .envrc loader
if command -v direnv >/dev/null 2>&1; then
  eval "$(direnv hook zsh)"
fi


export CLICOLOR=1
export LSCOLORS="GxFxCxDxBxegedabagaced"

# Starship prompt (always last)
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

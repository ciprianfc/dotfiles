# Keep $PATH entries unique across reloads
typeset -U path

# Homebrew (Apple Silicon)
if [ -x "/opt/homebrew/bin/brew" ]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi

# User-level binaries (uv Python tools, custom scripts)
export PATH="$HOME/.local/bin:$PATH"

# dotnetup: begin
if [ -x '/Users/ciprianfc/.dotnetup/dotnetup' ]; then
    eval "$('/Users/ciprianfc/.dotnetup/dotnetup' env script --shell zsh --dotnet --dotnetup)"
fi
# dotnetup: end

# .NET global tools
export PATH="$HOME/.dotnet/tools:$PATH"

# Go workspace & tools
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"

# Node.js (fnm non-interactive path support)
if command -v fnm >/dev/null 2>&1; then
  eval "$(fnm env --shell zsh)"
fi

# Rust (rustup & cargo)
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Added by Toolbox App
export PATH="$PATH:/Users/ciprianfc/Library/Application Support/JetBrains/Toolbox/scripts"


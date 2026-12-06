# Locale
export LC_ALL=en_US.UTF-8

# GpG agent
export GPG_TTY=$(tty)

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# If cargo is installed
if [[ -d "$HOME/.cargo" ]]; then
  export PATH="$HOME/.cargo/bin:$PATH"
else
  echo -e "\033[0;31mWARNING: Cargo is not installed\033[0m"
fi

# >>> Homebrew <<<
# macOS only. Linux (Omarchy) has no Homebrew; linuxbrew is used if it ever shows up.
if [[ "$(uname)" == "Darwin" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
    export PATH="/Users/$USER/Library/Application Support/Coursier/bin:$PATH"
    export PATH="/usr/local/bin:$PATH"

    export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
    export LDFLAGS="-L/opt/homebrew/opt/llvm/lib"
    export CPPFLAGS="-I/opt/homebrew/opt/llvm/include"
else
    [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]] && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
    export PATH="$HOME/.local/share/coursier/bin:$PATH"
fi

export K9S_CONFIG_DIR=~/.config/k9s

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.kstack/bin:$PATH"

[[ -f "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

if [[ "$(uname)" == "Darwin" ]]; then
  if [[ -z "$GITLAB_API_KEY" ]]; then
    _gitlab_key="$(security find-generic-password -s gitlab-pat -a gitlab -w 2>/dev/null)"
    [[ -n "$_gitlab_key" ]] && export GITLAB_API_KEY="$_gitlab_key"
    unset _gitlab_key
  fi
fi

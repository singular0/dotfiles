#!/bin/sh

set -e

if [ "$(uname -s)" = "Darwin" ]; then
  echo "Configuring macOS:"

  if ! command -v brew >/dev/null 2>&1; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  echo "Installing CLI tools..."
  brew install fd fzf mise ripgrep zinit zoxide
fi


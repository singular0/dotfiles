#!/bin/sh

if [ -f "/etc/arch-release" ]; then
  echo "Configuring Arch Linux:"

  if ! command -v pakku >/dev/null 2>&1; then
    echo "Installing pakku..."
    build_dir="$(mktemp -d)"
    git clone https://aur.archlinux.org/pakku.git "${build_dir}"
    makepkg -si
    rm -rf "${build_dir}"
  fi

  echo "Installing CLI tools..."
  pakku -Sy --noconfirm fd fzf mise ripgrep zinit zoxide zsh

  echo "Changing shell to zsh..."
  sudo chsh -s /bin/zsh "$(whoami)"
fi

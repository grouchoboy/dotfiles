#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.local/bin:$PATH"

sudo dnf -y install git vim-enhanced \
	fzf ripgrep podman podman-compose inotify-tools distrobox \
	bat vgrep stow tree-sitter-cli \
	direnv httpie fish

if command -v mise >/dev/null 2>&1; then
    echo "Mise already installed"
elif [ -x "$HOME/.local/bin/mise" ]; then
    echo "Mise already installed"
else
    echo "mise not found. Installing..."
    curl https://mise.run | sh
fi

if ! command -v agy >/dev/null 2>&1; then
    echo "agy CLI not found. Installing..."
    curl -fsSL https://antigravity.google/cli/install.sh | bash
fi


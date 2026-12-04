#!/usr/bin/env bash
set -euo pipefail

sudo dnf -y install git vim-enhanced \
	fzf ripgrep podman podman-compose inotify-tools distrobox \
	bat vgrep stow tree-sitter-cli \
	direnv httpie fish

if command -v mise >/dev/null 2>&1; then
    echo "Mise already installed"
elif [ -x "$HOME/.local/bin/mise" ]; then
    echo "Mise already installed"
else
    curl https://mise.run | sh
fi


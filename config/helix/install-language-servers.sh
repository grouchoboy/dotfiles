#!/usr/bin/env bash
set -euo pipefail

if ! command -v npm >/dev/null 2>&1; then
    echo "npm is not installed; install node/npm first" >&2
    exit 1
fi

echo "Installing vscode-langservers-extracted (provides vscode-css-language-server)"
npm install --global vscode-langservers-extracted

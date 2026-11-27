{ pkgs, inputs, ... }:

{
  # System-wide packages installed on all machines
  environment.systemPackages = with pkgs; [
    # Core CLI & Editors
    vim
    neovim
    git
    wget
    curl

    # Build tools & Dotfiles & Shell utils
    zsh
    fish
    gcc
    gnumake
    tree-sitter
    nodejs
    stow
    htop
    tmux
    tree
    jq
    unzip
    zip

    # Password management CLI
    bitwarden-cli

    # AI coding agents
    inputs.pi.packages.${pkgs.stdenv.hostPlatform.system}.pi
    inputs.antigravity-nix.packages.${pkgs.system}.google-antigravity-cli
  ];
}

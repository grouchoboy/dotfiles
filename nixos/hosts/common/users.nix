{ pkgs, ... }:

{
  # Enable zsh
  programs.zsh.enable = true;
  programs.fish.enable = true;

  # Define default user account
  users.users.manu = {
    isNormalUser = true;
    description = "manu";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
    packages = with pkgs; [ ];
  };
}

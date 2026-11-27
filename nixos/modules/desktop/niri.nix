{ lib, config, pkgs, ... }:

let
  cfg = config.modules.desktop.niri;
in
{
  options.modules.desktop.niri = {
    enable = lib.mkEnableOption "Niri Window Management";
  };

  config = lib.mkIf cfg.enable {
    programs.niri.enable = true;
    # services.displayManager.gdm.enable = true;
    hardware.graphics.enable = true;

    # Enable common desktop apps by default when GNOME is enabled
    modules.desktop.apps.enable = lib.mkDefault true;

    services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${config.programs.niri.package}/bin/niri-session";
        user = "manu"; # Replace with your actual username
      };
    };
  };

  # Fix for user-manager path scoping on niri systemd service
  systemd.user.services.niri.enableDefaultPath = false;

    environment.systemPackages = with pkgs; [
      alacritty   # Default terminal expected by niri bindings
      fuzzel      # Application launcher (Super + D)
      waybar      # Status bar
      swaylock    # Screen locker
      xwayland-satellite # Highly recommended for XWayland app support
      nautilus
      ashell
    ];
  };
}

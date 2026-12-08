{ lib, config, pkgs, ... }:

let
  cfg = config.modules.desktop.gnome;
in
{
  options.modules.desktop.gnome = {
    enable = lib.mkEnableOption "GNOME Desktop Environment";
  };

  config = lib.mkIf cfg.enable {
    # Enable GDM and GNOME Desktop
    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;

    # Enable common desktop apps by default when GNOME is enabled
    modules.desktop.apps.enable = lib.mkDefault true;

    programs.gpaste.enable = true;

    environment.systemPackages = with pkgs; [
      gnomeExtensions.blur-my-shell
      gnome-extension-manager
    ];

    programs.dconf.profiles.user.databases = [
      {
        settings = {
          "org/gnome/desktop/interface" = {
            text-scaling-factor = 1.15;
          };
          "org/gnome/desktop/wm/keybindings" = {
            switch-to-workspace-left = [ "<Control><Super>Left" ];
            switch-to-workspace-right = [ "<Control><Super>Right" ];
            move-to-workspace-left = [ "<Control><Alt><Super>Left" ];
            move-to-workspace-right = [ "<Control><Alt><Super>Right" ];
            close = [ "<Super>q" ];
            show-desktop = [ "<Super>d" ];
            switch-input-source = [ "<Super><Alt>space" ];
          };
          "org/gnome/shell/keybindings" = {
            toggle-overview = [ "<Super>space" ];
          };
        };
      }
    ];
  };
}

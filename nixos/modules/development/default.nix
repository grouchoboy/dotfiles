{ lib, pkgs, config, ... }:

let
  cfg = config.modules.development;
in
{
  options.modules.development = {
    enable = lib.mkEnableOption "Development tools";
  };

  config = lib.mkIf cfg.enable {
    # modules.development.plan9port.enable = lib.mkDefault true;

    environment.systemPackages = with pkgs; [
      go
      gopls
      mise
    ];
  };
}

{ lib, pkgs, config, ... }:

let
  cfg = config.modules.development.plan9port;
  plan9Root = "${pkgs.plan9port}/plan9";
in
{
  options.modules.development.plan9port = {
    enable = lib.mkEnableOption "Plan 9 from User Space (plan9port)";

    plumber.enable = lib.mkEnableOption "Plan 9 plumber user service" // {
      default = true;
    };

    fontsrv.enable = lib.mkEnableOption "Plan 9 fontsrv user service" // {
      default = true;
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      plan9port
      # Required by plan9port's `web` and default plumbing rules to open URLs/files
      xdg-utils
    ];

    # plan9port in nixpkgs lives under $out/plan9 rather than /usr/local/plan9
    environment.sessionVariables = {
      PLAN9 = plan9Root;
    };

    # Append $PLAN9/bin to the END of PATH (never prepend) so unique Plan 9 tools
    # (acme, sam, plumber, fontsrv, 9term, 9p, rc, mk) work directly while avoiding
    # collisions with GNU/POSIX utilities (ls, sed, grep, cat, awk, sort, etc.).
    # Use `9 <cmd>` when you explicitly want the Plan 9 version of a colliding tool.
    environment.extraInit = ''
      export PATH="$PATH:${plan9Root}/bin"
    '';

    # Start plumber tied to the graphical session so it inherits DISPLAY (including
    # XWayland under GNOME/Niri) and uses the same /tmp/ns.$USER.$DISPLAY namespace
    # as acme/sam/9term. Keep /run/current-system/sw/bin before $PLAN9/bin in PATH
    # so host scripts like xdg-open don't break on Plan 9's sed/grep.
    systemd.user.services.plan9-plumber = lib.mkIf cfg.plumber.enable {
      description = "Plan 9 Plumber";
      enableDefaultPath = false;
      partOf = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      wantedBy = [ "graphical-session.target" ];
      unitConfig.ConditionEnvironment = "DISPLAY";
      environment = {
        PLAN9 = plan9Root;
        PATH = "/run/current-system/sw/bin:${plan9Root}/bin";
      };
      serviceConfig = {
        Type = "simple";
        ExecStart = "${plan9Root}/bin/plumber -f";
        Restart = "on-failure";
      };
    };

    # Expose host Fontconfig/FreeType fonts over 9P (/mnt/font/...) for acme/sam.
    systemd.user.services.plan9-fontsrv = lib.mkIf cfg.fontsrv.enable {
      description = "Plan 9 Font Server (fontsrv)";
      partOf = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      wantedBy = [ "graphical-session.target" ];
      unitConfig.ConditionEnvironment = "DISPLAY";
      environment = {
        PLAN9 = plan9Root;
      };
      serviceConfig = {
        Type = "simple";
        ExecStart = "${plan9Root}/bin/fontsrv";
        Restart = "on-failure";
      };
    };
  };
}

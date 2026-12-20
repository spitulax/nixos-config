{ config
, pkgs
, lib
, ...
}:
let
  cfg = config.configs.desktop.wmEnvironment;

  package = pkgs.cliphist;
in
{
  config = lib.mkIf cfg.enable {
    home.packages = [ package ];
    systemd.user = {
      services = {
        cliphist = {
          Unit = {
            Description = "Clipboard history manager for Wayland";
            After = cfg.sessionTargets;
            PartOf = cfg.sessionTargets;
            Before = "wipe-cliphist.timer";
            Wants = "wipe-cliphist.timer";
          };
          Service = {
            Type = "exec";
            ExecStart = "${pkgs.wl-clipboard}/bin/wl-paste --watch ${lib.getExe package} store";
            Restart = "always";
            Slice = "background.slice";
          };
          Install.WantedBy = cfg.sessionTargets;
        };
        wipe-cliphist = {
          Unit.Description = "Wipe cliphist database";
          Service = {
            Type = "oneshot";
            ExecStart = "${lib.getExe package} wipe";
            Slice = "background.slice";
          };
        };
      };
      timers.wipe-cliphist = {
        Timer = {
          Unit = "wipe-cliphist.service";
          OnStartupSec = "0";
          OnUnitActiveSec = "12h";
        };
      };
    };
  };
}

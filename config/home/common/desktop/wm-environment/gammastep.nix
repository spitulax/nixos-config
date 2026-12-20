{ config
, lib
, pkgs
, ...
}:
let
  cfg = config.configs.desktop.wmEnvironment;

  temperature = {
    day = 6500;
    night = 5000;
  };
  dawnTime = "4:30-6:00";
  duskTime = "17:30-19:00";

  # Script to change gamma to whatever I like
  script = pkgs.writeShellScriptBin "gamma" ''
    GAMMA=''${1:-1.5}

    cleanup() {
        if kill -0 "$CHILD_PID"; then
            kill -TERM "$CHILD_PID"
            wait "$CHILD_PID"
        fi

        systemctl --user start gammastep.service
        exit 130
    }

    trap cleanup SIGINT SIGTERM

    systemctl --user stop gammastep.service
    gammastep -o -g "$GAMMA:$GAMMA:$GAMMA" &

    CHILD_PID=$!
    wait "$CHILD_PID"
  '';
in
{
  config = lib.mkIf cfg.enable {
    services.gammastep = {
      enable = true;
      tray = false;
      inherit dawnTime duskTime temperature;
    };

    home.packages = [
      script
    ];

    systemd.user.services.gammastep = {
      Unit = {
        After = lib.mkForce cfg.sessionTargets;
        PartOf = lib.mkForce cfg.sessionTargets;
      };
      Install.WantedBy = lib.mkForce cfg.sessionTargets;
    };
  };
}

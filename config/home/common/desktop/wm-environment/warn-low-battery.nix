{ config
, lib
, pkgs
, ...
}:
let
  cfg = config.configs.desktop.wmEnvironment;

  # NOTREALLYIMPORTANT: BAT0 is harcoded
  script = ''
    while :; do
      WARNING=$(${lib.getExe pkgs.upower} -i /org/freedesktop/UPower/devices/battery_BAT0 | ${lib.getExe pkgs.gawk} '/^\s*warning-level:/ {print $2}')
      if [[ "$WARNING" = "low" ]] && [[ $HAS_SENT -eq 0 ]]; then
        ${lib.getExe pkgs.libnotify} -u critical "󱟟 Battery is Low"
        HAS_SENT=1
      elif [[ "$WARNING" != "low" ]] && [[ $HAS_SENT -eq 1 ]]; then
        HAS_SENT=0
      fi
      ${pkgs.coreutils}/bin/sleep 10
    done
  '';

  unitScript = pkgs.makeUnitScript "warn-low-battery" script;
in
{
  config = lib.mkIf cfg.enable {
    systemd.user.services.warn-low-battery = {
      Unit = {
        Description = "Warns user when the battery reaches `services.upower.percentageLow` with `notify-send`";
        After = cfg.sessionTargets;
        PartOf = cfg.sessionTargets;
      };
      Service = {
        Type = "exec";
        ExecStart = "${lib.meta.getExe unitScript}";
        Restart = "always";
        Slice = "background.slice";
      };
      Install.WantedBy = cfg.sessionTargets;
    };
  };
}

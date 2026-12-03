{ lib
, config
, pkgs
, ...
}:
let
  cfg = config.configs.desktop.sway;

  settingsFormat = pkgs.formats.ini { };
  xdg-desktop-portal-wlr-config = settingsFormat.generate "xdg-desktop-portal-wlr.ini" {
    screencast = {
      chooser_type = "dmenu";
      chooser_cmd = "tofi --prompt-text SCREENCAST --config ~/.config/tofi/vertical";
    };
  };
in
{
  # For some unknown reason, setting xdg.portal in home-manager fixes the bug
  # where xdg-desktop-portal-gtk would have a very large window.
  config = lib.mkIf cfg.enable {
    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        xdg-desktop-portal-wlr
      ];
      config.sway = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = "wlr";
        "org.freedesktop.impl.portal.Screenshot" = "wlr";
        "org.freedesktop.impl.portal.Inhibit" = "none";
      };
    };

    systemd.user.services.xdg-desktop-portal-wlr = {
      Unit = {
        Description = "XDG desktop portal wlroots (screencasting)";
        After = "sway-session.target";
        PartOf = "sway-session.target";
      };
      Service = {
        Type = "exec";
        ExecStart = "${pkgs.xdg-desktop-portal-wlr}/libexec/xdg-desktop-portal-wlr --config=${xdg-desktop-portal-wlr-config}";
        Restart = "always";
        Slice = "app.slice";
        Environment = [
          "PATH=${lib.makeBinPath [ pkgs.tofi ]}"
        ];
      };
      Install.WantedBy = [ "sway-session.target" ];
    };
  };
}

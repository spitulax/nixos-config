{ config
, lib
, pkgs
, ...
}:
let
  cfg = config.configs.desktop;
in
{
  imports = [
    # ./hyprland
    # ./hyprlock
    # ./hyprswitch
    # ./rofi
    ./sway
    # ./tofi
    # ./waybar
    ./wm-environment
    ./easyeffects.nix
    # ./udiskie.nix
  ];

  options.configs.desktop = {
    enable = lib.mkEnableOption "desktop";
  };

  config = lib.mkIf cfg.enable {
    fonts.fontconfig.enable = true;

    home.packages = with pkgs; [
      # core
      wl-clipboard # wayland clipboard
      # wtype # wayland xdotool
      zenity # GUI from shell scripts

      # misc
      networkmanagerapplet
      playerctl
      dragon-drop # drag and drop
    ];

    services.playerctld.enable = true;
  };
}

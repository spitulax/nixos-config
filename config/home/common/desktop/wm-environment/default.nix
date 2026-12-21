{ config
, lib
, pkgs
, ...
}:
let
  cfg = config.configs.desktop.wmEnvironment;
in
{
  imports = [
    ./mako
    ./brightness.nix
    ./cliphist.nix
    ./gammastep.nix
    ./gtk.nix
    ./kvantum.nix
    ./qt.nix
    ./tofi.nix
    ./volume.nix
    ./warn-low-battery.nix
    ./xdg-desktop-portal.nix
  ];

  options.configs.desktop.wmEnvironment = {
    enable = lib.mkEnableOption
      "additional programs for standalone window managers (assumed to be Wayland-based)";
    gtkConfig = lib.mkEnableOption "GTK configuration, may conflict with desktop environment";
    sessionTargets = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      example = [ "sway-session.target" ];
      default = [ ];
      description = "systemd targets that requires this module's services";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      hyprpicker
      hyprpolkitagent
      mypkgs.gripper
    ];
    services.polkit-gnome.enable = true;

    # May fix keyring not unlocked after boot.
    services.gnome-keyring.enable = lib.mkForce false;

    home.pointerCursor = {
      enable = true;
      gtk.enable = true;
      x11.enable = true;
      package = pkgs.whitesur-cursors;
      name = "WhiteSur-cursors";
      size = 36;
    };
  };
}

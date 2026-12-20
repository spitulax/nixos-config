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
    ./tofi.nix
    ./volume.nix
    ./warn-low-battery.nix
    ./xdg-desktop-portal.nix
  ];

  options.configs.desktop.wmEnvironment = {
    enable = lib.mkEnableOption
      "additional programs for standalone window managers (assumed to be Wayland-based)";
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
  };
}

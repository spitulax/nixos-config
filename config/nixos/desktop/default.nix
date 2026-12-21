{ config
, lib
, ...
}:
let
  inherit (lib)
    mkEnableOption
    mkOption
    types
    ;

  cfg = config.configs.desktop;
in
{
  imports = [
    ./bluetooth.nix
    ./display-manager.nix
    ./fonts.nix
    # ./hyprland.nix
    ./input.nix
    ./opengl.nix
    ./plasma6.nix
    ./sound.nix
    ./sway.nix
    ./wm-environment.nix
  ];

  options.configs.desktop = {
    enable = mkEnableOption "desktop specific modules";
    environments = {
      sway = mkEnableOption "Sway";
      plasma6 = mkEnableOption "KDE Plasma 6";
    };
    defaultSession = mkOption {
      type = types.nullOr (types.enum (builtins.attrNames cfg.environments));
      default = null;
      description = "The default desktop environment to log into.";
    };
    displayManager = mkEnableOption "custom display manager, for standalone window manager";
    wmEnvironment = mkEnableOption
      "additional programs for standalone window managers (assumed to be Wayland-based)";
  };

  config = lib.mkIf cfg.enable {
    programs.xwayland.enable = true;

    # Takes up a lot of space.
    services.speechd.enable = lib.mkForce false;
  };
}

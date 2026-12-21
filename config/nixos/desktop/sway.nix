{ config
, lib
, ...
}:
{
  config = lib.mkIf config.configs.desktop.environments.sway {
    programs.sway = {
      enable = true;
      wrapperFeatures.gtk = true;
    };

    # Desktop portals are enabled through home-manager
    xdg.portal = {
      enable = lib.mkForce false;
      extraPortals = lib.mkForce [ ];
      # nixpkgs provided xdg-desktop-portal-wlr won't work because it can't find any dmenu program.
      wlr.enable = lib.mkForce false;
    };

    configs.desktop.wmEnvironment = true;

    security.pam.services = {
      swaylock = { };
    };
  };
}

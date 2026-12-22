{ config
, lib
, pkgs
, ...
}:
let
  cfg = config.configs.desktop.environments.plasma6;
in
{
  # TODO: plasma-manager <https://github.com/nix-community/plasma-manager#capturing-your-current-configuration-with-rc2nix>
  config = lib.mkIf cfg {
    services = {
      desktopManager.plasma6.enable = true;
      displayManager.plasma-login-manager.enable = true;
    };

    environment.plasma6.excludePackages = with pkgs.kdePackages; [
      aurorae
      konsole
      elisa
      kate
      ktexteditor
      krdp
    ];

    programs = {
      kde-pim.enable = false;
    };

    environment.sessionVariables = {
      PINENTRY_KDE_USE_WALLET = "1";
    };
  };
}

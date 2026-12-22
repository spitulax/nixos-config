{ config
, lib
, pkgs
, ...
}:
let
  cfg = config.configs.desktop;
in
{
  config = lib.mkIf (cfg.enable && cfg.wmEnvironment) {
    services.blueman = {
      enable = true;
    };

    environment.systemPackages = with pkgs.kdePackages; [
      kwallet
      kwallet-pam
      kwalletmanager
    ];
    services.dbus.packages = [ pkgs.kdePackages.kwallet ];
    xdg.portal.extraPortals = [ pkgs.kdePackages.kwallet ];
    security.pam.services = {
      login.kwallet = {
        enable = true;
        forceRun = true;
        package = pkgs.kdePackages.kwallet-pam;
      };
    };
    programs.gnupg.agent.pinentryPackage = pkgs.pinentry-qt;

    # GNOME keyring
    # services.gnome = {
    #   gnome-keyring.enable = true;
    #   gcr-ssh-agent.enable = false;
    # };
    # programs.seahorse.enable = true;
    # security.pam.services = {
    #   login.enableGnomeKeyring = true;
    # };
    #
    # # May fix keyring not unlocked after boot.
    # environment.loginShellInit = ''
    #   if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    #     eval $(${pkgs.gnome-keyring}/bin/gnome-keyring-daemon --start --components=pkcs11,secrets,ssh)
    #     export SSH_AUTH_SOCK
    #     export GNOME_KEYRING_CONTROL
    #   fi
    # '';
  };
}

{ pkgs
, lib
, ...
}:
let
  cacheTime = 1 * 7 * 24 * 60 * 60;
in
{
  security = {
    polkit.enable = true;
    pam.services = {
      login.enableGnomeKeyring = true;
      sddm.enableGnomeKeyring = true;
    };
  };
  services.gnome = {
    gnome-keyring.enable = true;
    gcr-ssh-agent.enable = false;
  };
  environment.systemPackages = with pkgs; [
    libsecret
  ];
  programs.seahorse.enable = true;
  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = lib.mkForce pkgs.pinentry-qt;
    enableExtraSocket = true;
    settings = {
      default-cache-ttl = cacheTime;
      default-cache-ttl-ssh = cacheTime;
      max-cache-ttl = cacheTime;
      max-cache-ttl-ssh = cacheTime;
    };
  };

  # May fix keyring not unlocked after boot.
  environment.loginShellInit = ''
    if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
      eval $(${pkgs.gnome-keyring}/bin/gnome-keyring-daemon --start --components=pkcs11,secrets,ssh)
      export SSH_AUTH_SOCK
      export GNOME_KEYRING_CONTROL
    fi
  '';
}

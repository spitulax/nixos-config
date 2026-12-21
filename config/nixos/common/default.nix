{ pkgs
, lib
, ...
}:
{
  imports = [
    ./locale.nix
    ./nix.nix
    ./openssh.nix
    ./packages.nix
    ./security.nix
  ];

  config = {
    # Bootloader
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    # Networking
    networking.networkmanager.enable = true;

    # Sudo
    security.sudo = {
      execWheelOnly = true;
    };

    # Services
    services = {
      dbus.packages = [ pkgs.gcr_4 ];
      gvfs.enable = true;
      udisks2.enable = true;
    };

    # Misc.
    users.mutableUsers = false;
    documentation.man.cache.enable = lib.mkForce false;
  };
}

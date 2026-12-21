{ myLib
, pkgsFor
, users
, ...
}: {
  # NixOS configs
  nixosConfigurations = {
    # Personal laptop
    "barbatos" = myLib.nixosConfig {
      hostname = "barbatos";
      users = with users; [ bintang ];
      pkgs = pkgsFor.x86_64-linux;
    };
  };

  # Home configs
  # The actual config is set in `users` argument of `myLib.nixosConfig`.
  # This is to export the configurations to the flake output.
  homeConfigurations = {
    # Personal laptop
    "bintang@barbatos" = myLib.homeManagerConfig {
      user = users.bintang;
      hostname = "barbatos";
      pkgs = pkgsFor.x86_64-linux;
      specialisations = [
        "plasma6"
        # "sway"
      ];
    };
  };
}

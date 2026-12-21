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
  # Configurations here is only for easy access through the REPL.
  homeConfigurations = {
    # Personal laptop
    "bintang@barbatos" = myLib.homeManagerConfig {
      user = users.bintang;
      hostname = "barbatos";
      pkgs = pkgsFor.x86_64-linux;
    };
  };
}

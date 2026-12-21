# Flake

Stuff to be imported by [`/flake.nix`](../flake.nix).

## [`configs.nix`](./configs.nix)

Declaration of configs. Use `myLib.nixosConfig` and `myLib.homeManagerConfig` functions to define
NixOS configs and Home Manager configs respectively.

NixOS configs' attribute names should be the hostnames. The config module is automatically searched
from `/hosts/<hostname>`.

Home Manager configs' attribute names should be `<username>@<hostname>`. The config module is
automatically searched from located in `/users/<username>_<hostname>` one for each combination of
users and host systems.

## [`users.nix`](./users.nix)

Declaration of users. Use `myLib.mkUser` function to define users.

## [`vars.nix`](./flake/vars.nix)

Variables that are shared by configs, modules, etc. so they are declared in the flake to make them
globally accessible.

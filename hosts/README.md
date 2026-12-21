# Hosts

## Configuring

The config for each host is located in the subdirectory named the same as the hostname. Enable
config options from there for a specific machine.

The function `myLib.nixosConfig` called from [`/flake/configs.nix`](../flake/configs.nix)
automatically searches for the configs defined here. The [NixOS options module](../config) are
automatically imported and useable here.

See [this file](./barbatos/default.nix) for an example of NixOS host config.

## Special Arguments

See [here](../config/README.md#special-arguments).

## Devices

- `barbatos`: Personal laptop (HP EliteBook 840 G5)

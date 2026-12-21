# Users

- `bintang`: Me

## Configuring

This directory contains configurations for users in a **specific** host. The configurations can
utilize the [Home Manager options module](../config), both the [common](../config/home/common) and
the user-specific module.

A user has different configurations for each host it is in. To add configs that are user-specific
but not host-specific, consider adding an option to
[Home Manager options module](../config/README.md#home-manager) and explicitly enable the option for
each host, or make it enabled by default.

See [this file](./bintang_barbatos/default.nix) for an example of Home Manager config.

## Special Arguments

See [here](../config/README.md#special-arguments).

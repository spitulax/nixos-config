# Users

- `bintang`: Me

## Config

This directory contains the configuration for a user in a **specific** host. The configurations can
utilize modules in [/config/home](../config/home), both the [common](../config/home/common) and the
user-specific module.

See [here](./bintang_barbatos/default.nix) for an example of Home Manager config module.

## Special Arguments

See [here](../config/README.md#special-arguments).

## Structure

Each subdirectory contains a configuration for a user in a host machine. The name format is
`<username>_<hostname>` because I don't want to nest another directory just to kind of structure
this directory hierarchically.

# Config

This directory is where config options are declared. Non-host-specific configs should be defined as
toggleable options here. See [configuration scheme](../README.md#configuration-scheme) for usage.

## Adding Options

### NixOS

Add a file/directory to [`./nixos/`](./nixos), inside it lives a NixOS module that defines the
options and the config associated with the options. An option must be inside the `configs` namespace
and should reflect the hierarchy inside the directory. See [`template.nix`](./template.nix).

Do not forget to import the file/directory in `default.nix`.

### Home Manager

Mostly the same as [above](#nixos) but add the files to `./home/<username>` instead. If `username`
is `common`, it will be available for all users.

## Special Arguments

Alongside default arguments passed by NixOS and Home Manager, other arguments are passed to modules.
These extra arguments are defined in [`/flake.nix`](../flake.nix) as `specialArgs`.

Note that too many special arguments slows down the build time.

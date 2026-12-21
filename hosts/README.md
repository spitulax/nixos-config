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

## Adding Specializations

Simply configure the NixOS option `specialisation`.

If you want to configure Home Manager for the specialization, add this inside the specialization's
ocnfig for every user that needs it:

```
home-manager.users.<username> = homeSpecialisations."<username>@<hostname>".<specialization>;
```

`homeSpecialisations` is part of the special arguments. To have the specialization module available,
inside [`/flake/configs.nix`](../flake/configs.nix) add into the `specialisations` argument the name
of available specializations. The directory `users/<username>_<hostname>/specialisations/<name>`
contains the specialization's config.

Building a NixOS specialization will also build its Home Manager specialization automatically. But
if you build Home Manager only, you must specify the specialization in the arguments.

## Devices

- `barbatos`: Personal laptop (HP EliteBook 840 G5)

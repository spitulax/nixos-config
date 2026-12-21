# Modules

These modules are optional features that can be manually imported. Import it by adding
`outputs.nixosModules.<name>` or `outputs.homeManagerModules.<name>` to the `imports` attribute
inside a config.

Make sure to add the modules in `default.nix`.

## NixOS Modules

## Home Manager Modules

- `keymapper`: Enable keymapper user config and service
- `webApps`: Add browser apps to desktop entry declaratively

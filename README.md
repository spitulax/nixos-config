<h1 align="center">spitulax's NixOS Config</h1>

This is my [NixOS] configuration for my systems with [Nix Flake]. If you want to grab something from
here, feel free!

## Structure

This is my first attempt at centralizing NixOS configuration. This repo starts out humbly before
gradually turning into a mess. The current structure emerged slowly from me trying to refactor parts
of the config one at a time and from old structure that's stuck from the dawn of this repo, so there
was no planned structuring but I'm happy with this (for now).

- [`assets/`](./assets): Images needed for the config
- [`config/`](./config): See [here](./config/README.md)
- [`flake/`](./flake): See [here](./flake/README.md)
- [`helper/`](./helper): Helper script. Don't ask why it's written in Go.
- [`hosts/`](./hosts): Host-specific configs
- [`keys/`](./keys): See [here](./keys/README.md)
- [`lib/`](./lib): Helper functions (imported as `myLib` to flake)
- [`modules/`](./modules): See [here](./modules/README.md)
- [`mypkgs/`](./mypkgs): See [here](./mypkgs/README.md)
- [`overlays/`](./overlays): Nix overlays (imported to flake)
- [`secrets/`](./secrets): See [here](./secrets/README.md)
- [`users/`](./users): See [here](./users/README.md)
- [`flake.nix`](./flake.nix): The root of this entire repo
- [`default.nix`](./default.nix): Mostly there so I can use `lib/` from REPL
- [`Makefile`](./Makefile): Command shortener, e.g. `make nixos` for building NixOS configs,
  `make home` for building Home Manager configs, etc.

## REPL Tricks

Adding something to the flake's output means that it will be easily accessible from Nix REPL. The
idea is that the REPL is the best place to just quickly test the configs. So I've added some things
to the flake's output for easy access and also I've made so that if you load this flake in Nix REPL,
configurations declared in `./flake/configs.nix` are easily accessible by using `nixos-<hostname>`
for NixOS configs or `home-<username>-<hostname>` for Home Manager configs. This makes searching for
options and debugging much more convenient.

## Running Helper Script

Simply run `./help`.

## Configuration Scheme

Configurations can be defined modularly. That is, to add a config, instead of defining it directly
for a specific host or user, define an option which enables said config. With this, to enable the
config in a host or user, simply enable the option.

The options should live inside [`/config/`](./config) and the host and user specific configs should
live inside [`/hosts/`](./hosts) and [`/users/`](./users) respectively. Note that user specific
configs require you to specify for which host are they for. To define a host-agnostic user config,
add the options to `/config/home/<username>` and enable them explicitly on desired hosts, or make
the option enabled by default.

If the hosts and users are defined using the method described over the next sections, modules inside
[`/config/`](./config) should be automatically imported for use in [`/hosts/`](./hosts) and
[`/users/`](./users).

## NixOS Config

### Adding host config

In [`/flake/configs.nix`](./flake/configs.nix), add an attribute to `nixosConfigurations` using
`myLib.nixosConfig`. The attribute name is the hostname and the config module for the host is
located in `hosts/<hostname>` directory. Also see the function documentation
[here](./lib/extra.nix). You can add users to the host from the `users` attribute set. See
[here](./hosts/barbatos/default.nix) for an example of host config module.

#### SSH Keys

Add a pair of SSH public keys (rsa and ed25519) if `config.configs.openssh.addHostKeys` is `true`.
The rsa key should be password protected, the ed25519 key should not. Put the public keys at
`/keys/hosts/<hostname>/ssh-rsa.pub` and `/keys/hosts/<hostname>/ssh-ed25519.pub`.

### Host config module

You can use the modules in [`/config/nixos/`](./config/nixos). It makes the config easily
customisable with pre-defined options. If something needs to be adjusted for a single host put the
module inside the `hosts/<hostname>` directory and adjust the needed options like usual.

### Adding `nixosConfigModule` options

See [here](./config/README.md#adding-an-option).

## Home Manager Config

### Adding a user

A user also means a Home Manager config/profile. One Home Manager user/config can be used for
multiple hosts. To add it, add an attribute to [`/flake/users.nix`](./flake/users.nix) using
`myLib.mkUser`. The user config defines common configuration that is the same for a user across all
hosts, and if the user is added to a host by `myLib.nixosConfig` (see [here](.#adding-host-config))
it will be automatically enabled for that host. Also see the function documentation
[here](./lib/extra.nix).

#### SSH Keys

Add a pair of SSH public keys (rsa and ed25519). The rsa key should be password protected, the
ed25519 key should not. Put the public keys at `/keys/users/<username>/ssh-rsa.pub` and
`/keys/users/<username>/ssh-ed25519.pub`. This is mandatory.

### Adding a user-host config

Adding a user-host config manually is not necessary for the user configuration to apply to the host.
But they are used to import the configuration to the REPL, see [here](.#repl-tricks).

In [`/flake/configs.nix`](./flake/configs.nix), add an attribute to `homeConfigurations` using
`myLib.homeManagerConfig` (see the function documentation [here](./lib/extra.nix)). The name of the
attribute should be `<username>@<hostname>`. The module for each declared combination of user and
host is located in `users/<username>_<hostname>` directory. See [here](./users/README.md) for
details.

### User config module

Just like [NixOS config module](#nixos-config), user config module is just like any regular
home-manager module. But the `users` attribute set provides a Home Manager module to simplify
customisation just like what `nixosConfigModule` does.

### Configuring home-manager for a user in a host

See [here](./config/README.md#adding-an-option).

## Components

Here are some of the programs configured in this repo.

#### Desktop

- **Display Manager**: None
- **Window Manager (Wayland)**: [Sway]

#### CLI Tools

- **Terminal Emulator**: [Kitty]
- **Terminal Multiplexer**: [Tmux]
- **Shell**: [Fish] [(details)](./config/home/bintang/cli/fish/README.md)
- **Shell Prompt**: [Starship]
- **Resource Monitoring**: [Btop]

#### GUI Apps

- **Browser**: [Vivaldi]
- **Screen Recording**: [OBS]
- **Password Manager**: [Bitwarden]
- **File Manager**: [Dolphin]
- **Screenshot**: [Gripper]
- **Media Player**: [Mpv]
- **Painting**: [Krita]
- **Image Viewer**: [Gwenview]
- **PDF Viewer**: [Okular]

#### Development

- **Text Editor**: [Neovim] [(details)](./config/home/bintang/nvim/README.md)
- **Some toolings**: [(details)](./config/home/bintang/dev.nix)

#### Misc

- **Terminal Colorschemes**: [Rosé Pine]
- **Font**: [Iosevka] with [Nerd Fonts]
- **File Syncing**: [Syncthing]
- **Key Remapper**: [keyd]
- **Secret Management**: [sops.nix]

#### And More!

## Cool Dotfiles

Dotfiles by other people that massively helped my Nix journey.

- <https://github.com/librephoenix/nixos-config>
- <https://github.com/jakehamilton/config>
- <https://github.com/Misterio77/nix-config>
- <https://github.com/ryan4yin/nix-config>
- <https://github.com/hlissner/dotfiles>
- <https://github.com/fufexan/dotfiles>

## To-Do

- [ ] Set up [impermanence](https://github.com/nix-community/impermanence)

[NixOS]: https://nixos.org/
[Nix Flake]: https://nixos.wiki/wiki/Flakes
[Kitty]: https://github.com/kovidgoyal/kitty
[Fish]: https://github.com/fish-shell/fish-shell
[Starship]: https://github.com/starship/starship
[Btop]: https://github.com/aristocratos/btop
[Vivaldi]: https://vivaldi.com/
[OBS]: https://obsproject.com/
[Bitwarden]: https://bitwarden.com/
[Neovim]: https://github.com/neovim/neovim
[Rosé Pine]: https://rosepinetheme.com/
[Iosevka]: https://github.com/be5invis/Iosevka
[Nerd Fonts]: https://github.com/ryanoasis/nerd-fonts
[Syncthing]: https://github.com/syncthing/syncthing
[Sway]: https://swaywm.org/
[Tmux]: https://github.com/tmux/tmux
[Dolphin]: https://apps.kde.org/dolphin
[Gripper]: https://github.com/spitulax/gripper
[Mpv]: https://mpv.io/
[Krita]: https://krita.org/
[Gwenview]: https://apps.kde.org/gwenview
[Okular]: https://invent.kde.org/graphics/okular
[sops.nix]: https://github.com/Mic92/sops-nix
[keyd]: https://github.com/rvaiya/keyd

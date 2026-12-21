<h1 align="center">spitulax's NixOS Config</h1>

This is my [NixOS] configuration for my systems with [Nix Flake]. If you want to grab something from
here, feel free!

## Structure

This is my first attempt at centralizing NixOS configuration. This repo starts out humble before
gradually turning into an over-engineered mess because I had too many ideas and too many free time
to implement them. The current structure emerged slowly from me trying to refactor parts of the
config one at a time and from old structure that's stuck from the dawn of this repo, so there was no
planned structuring but I'm happy with this (for now).

- [`assets/`](./assets): Images needed for the config
- [`config/`](./config): Config modules
- [`flake/`](./flake): Stuff for [`flake.nix`](./flake.nix)
- [`helper/`](./helper): Helper "script" (actually a Go program)
- [`hosts/`](./hosts): Host-specific configs
- [`keys/`](./keys): Public keys
- [`lib/`](./lib): Helper functions (imported as `myLib` to the flake)
- [`modules/`](./modules): Optional importable modules
- [`mypkgs/`](./mypkgs): User-defined packages
- [`overlays/`](./overlays): Nix overlays (imported to flake)
- [`secrets/`](./secrets): sops secrets
- [`users/`](./users): User-host config
- [`flake.nix`](./flake.nix): The root of this entire repo
- [`default.nix`](./default.nix): Mostly there so I can use `lib/` from REPL
- [`help`](./help): Shortcut to the helper script

## REPL Tricks

Adding something to the flake output means that it will be easily accessible from Nix REPL. The idea
is that the REPL is the best place to just quickly inspect configs. So I've added some things to the
flake output for easy access and also I've made it so that if you load this flake in the REPL,
configurations declared in [`/flake/configs.nix`](./flake/configs.nix) are easily accessible by
using `nixos-<hostname>` for NixOS configs or `home-<username>-<hostname>` for Home Manager configs.
This makes searching for options and debugging much more convenient.

## Configuration Scheme

Configurations can be defined modularly. That is, to add a config, instead of defining it directly
for a specific host or user, define an option which enables said config. With this, to apply the
config in a host or user, simply add a line that enables the option.

### Usage

Define the options inside [`/config/nixos`](./config/nixos) for NixOS config or
[`/config/home`](./config/home) for Home Manager config
([`/config/home/common`](./config/home/common) for all users or `/config/home/<username>` for a
specific one).

Enable the option from `/hosts/<hostname>` for NixOS config or `/users/<username>_<hostname>` for
Home Manager config.

If the hosts and users are defined using the method described over the next sections, modules inside
[`/config/`](./config) should be automatically imported for use in `/hosts/` and `/users/`.

For details, see [adding options](./config/README.md#adding-options),
[configuring hosts](./hosts/README.md#configuring) and
[configuring Home Manager](./users/README.md#configuring).

## NixOS Config

### Adding a host

In [`/flake/configs.nix`](./flake/configs.nix), add an attribute to `nixosConfigurations` using
`myLib.nixosConfig` function. The attribute name is the hostname and the config module for the host
is automatically located in `hosts/<hostname>` directory. You can add users for the host with the
`users` attribute set. See the file itself for examples. See [here](./hosts/barbatos/default.nix)
for an example of a host config.

#### SSH Keys

Add a pair of SSH public keys (rsa and ed25519) if `config.configs.openssh.addHostKeys` is `true`.
The rsa key should be password protected, the ed25519 key should not. Put the public keys at
`/keys/hosts/<hostname>/ssh-rsa.pub` and `/keys/hosts/<hostname>/ssh-ed25519.pub`.

## Home Manager Config

### Adding a user

A user also means a Home Manager config/profile. One Home Manager user/config can be used for
multiple hosts. To add it, add an attribute to [`/flake/users.nix`](./flake/users.nix) using
`myLib.mkUser` function. It automatically defines common configuration that is the same for the user
across all hosts, and if the user is added to a host by `myLib.nixosConfig` (see
[here](#adding-a-host)) it will be automatically enabled for that host.

To utilize the [REPL trick](#repl-tricks) and to export the configurations to the flake output, add
an attribute to `homeConfigurations` in [`/flake/configs.nix`](./flake/configs.nix) using
`myLib.homeManagerConfig` function. The name of the attribute should be `<username>@<hostname>`. The
module for each declared combination of user and host is located in `users/<username>_<hostname>`
directory.

#### SSH Keys

Add a pair of SSH public keys (rsa and ed25519). The rsa key should be password protected, the
ed25519 key should not. Put the public keys at `/keys/users/<username>/ssh-rsa.pub` and
`/keys/users/<username>/ssh-ed25519.pub`. This is required.

## Components

Programs, fonts or themes that I currently use. May be outdated.

#### Desktop

- **Display Manager**: None
- **Window Manager (Wayland)**: [Sway] and Plasma 6

#### CLI Tools

- **Terminal Emulator**: [Kitty]
- **Terminal Multiplexer**: [Tmux]
- **Shell**: [Fish] [(details)](./config/home/common/cli/fish)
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

- **Text Editor**: [Neovim] [(details)](./config/home/common/nvim)
- **Toolings**: [(details)](./config/home/common/dev.nix)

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

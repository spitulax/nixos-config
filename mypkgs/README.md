<h1 align="center">spitulax's Nix Packages</h1>

Collection of packages (derivations) for my needs. This also provides a way to automate update for
all packages declared here.

The [original mypkgs](https://github.com/spitulax/mypkgs) is discontinued in favor of integrating it
inside my config repo. This mypkgs only provides derivations and not binaries. Caching is also
removed.

<h2 align="center">List of Packages and Flakes</h2>

See [here](./list.md).

# Usage

## Auto-Update

Run `./help up` to update all packages and flakes, and also update flake inputs and the
[package list](./list.md).

Run `./help upscript -pkgs <packages>` or `./help upscript -flakes <flakes>` to update
packages/flakes manually.

Packages' last updated version and hash informations are stored in `pkg.json` files inside the
package's directory.

## Caching

Disabled for now.

## Adding Packages

Create a directory within [`/pkgs/`](./pkgs) and a `default.nix` file inside it that will house the
derivation file for the package. Simply declare the derivation using the usual Nix functions (e.g.
`stdenv.mkDerivation`).

But to utilize the auto-update feature, grab the source of the program using one of the function
declared in [`/utils/`](./utils/default.nix) which can be imported by adding the function's name to
the derivation attribute set argument, see one of the package declaration files for example.

For example, `gitHubPkg` function will fetch a GitHub repository's latest commit in the main or
specified branch, or the specified tag. It returns an attribute set containing the fetched source
and the version, and also some passthru attributes to enable the auto-update. Simply merge the
returned attribute set to the derivation.

Add the package to [`/pkgs/list.nix`](./pkgs/list.nix) by using `callPackage` function and passing
the package directory. Optionally wrap with functions from `myLib.drv` to configure
auto-update/caching for the package.

- `uncache` disables caching (unused)
- `unmaintain` disables auto-update
- `unupdated` disables updateability (through `./help upscript`)
- `ignore` disables all three

## Adding Flakes

To grab derivations from a flake without manually declaring them, add the flake to
[`/flakes/`](./flakes) in a similar fashion to packages. Use `nixFlake` function to define the
flake, for this add the flake to flake inputs in [`flake.nix`](./flake.nix) with the same name. Add
the flake to [`/flakes/list.nix`](./flakes/list.nix) and optionally wrap with functions from
`myLib.drv` like packages.

Add the package to [`/pkgs/list.nix`](./pkgs/list.nix) by using `getFlakePackage'` or `getByName` if
the package name is the same as the flake name. The package will depend on the flake for update.

# Neovim

My huge [Neovim] config. Uses [lazy.nvim] package manager and [NvChad] for UI stuff.

## Structure

- [`formatters/`]: [conform.nvim] custom formatters.
- [`internals/`]: Turns a sort of declarative configs into something neovim can use.
  - [`classes.lua`](./lua/internals/classes.lua): Class definition, documentation for objects.
  - [`for_lazy.lua`](./lua/internals/for_lazy.lua): Importing plugin specs to Lazy (kind of hacky).
  - [`languages.lua`](./lua/internals/languages.lua): Parses `LanguageConfig` objects defined in
    [`languages/`].
  - [`mappings.lua`](./lua/internals/mappings.lua): Parses [`mappings.lua`] and also `mappings`
    field of `PluginConfig` objects defined in [`plugins/`].
  - [`plugins.lua`](./lua/internals/plugins.lua): Parses `PluginConfig` objects defined in
    [`plugins/`].
- [`languages/`]: Language options, e.g. LSPs, Formatters, Autocommands. Each file returns
  `LanguageConfig` object and if `fts` is not set, the file name will be used for the filetype.
- [`lspconfigs/`]: LSP configurations, required to enable LSPs. Each file returns `LspConfig`
  object.
- [`plugins/`]: Plugin spec definitions. Each file returns `PluginConfig` object. Also contains a
  short description of the plugin.
- [`ui/`]: Highlights, statusline, and tabufline config. Used only from [`chadrc.lua`].
- [`autocmds.lua`]: User defined autocommands.
- [`chadrc.lua`]: NvChad UI config.
- [`mappings.lua`]: General (non-plugin-specific) mapping definitions.
- [`options.lua`]: User defined `init.lua`.
- [`utils.lua`]: Utility functions.

## Configuration

### Configuring key mappings

A mapping should be defined in [`mappings.lua`] if it's a general mapping. For plugin-specific
mapping, define `mappings` in the files inside [`plugins/`].

### Adding plugins

Add a new file into [`plugins/`] that returns `PluginConfig` object. By default, plugins are lazy
loaded. Don't forget to add the load condition or change `PluginConfig.spec.event` to
`"User FilePost"` for the default load condition.

## `lazy-lock.json`

This is just to make sure the Lazy version lock is available from this repo for reproducibility.
It's not the best solution since it makes running action that modifies the lock file cumbersome. But
I've made the `lazyup` script to specifically provide normal environment so that Lazy could write
into the lock file in `~/.config/nvim` and then updating the lock file in this repo.

[Neovim]: https://github.com/neovim/neovim
[NvChad]: https://github.com/NvChad/ui
[lazy.nvim]: https://github.com/folke/lazy.nvim
[conform.nvim]: https://github.com/stevearc/conform.nvim
[`formatters/`]: ./lua/formatters
[`internals/`]: ./lua/internals
[`languages/`]: ./lua/languages
[`lspconfigs/`]: ./lua/lspconfigs
[`plugins/`]: ./lua/plugins
[`ui/`]: ./lua/ui
[`autocmds.lua`]: ./lua/autocmds.lua
[`chadrc.lua`]: ./lua/chadrc.lua
[`mappings.lua`]: ./lua/mappings.lua
[`options.lua`]: ./lua/options.lua
[`utils.lua`]: ./lua/utils.lua

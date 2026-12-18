{ config
, pkgs
, lib
, hmLib
, ...
}:
let
  cfg = config.configs.neovim;
in
{
  imports = [
    ./lazyup.nix
  ];

  options.configs.neovim.enable = lib.mkEnableOption "neovim";

  config = lib.mkIf cfg.enable {
    programs.neovim = {
      enable = true;
      sideloadInitLua = true;
      withNodeJs = false;
      withPython3 = true;
      withRuby = false;
      extraPackages = with pkgs; [
        lua51Packages.lua
        lua51Packages.luarocks-nix
        gcc # C compiler is needed to install treesitter parsers
      ];
      plugins = [
        # for danielfalk/smart-open.nvim
        {
          type = "viml";
          plugin = pkgs.vimPlugins.sqlite-lua;
          config = "let g:sqlite_clib_path = '${pkgs.sqlite.out}/lib/libsqlite3.so'";
        }
      ];
      # extraPython3Packages = ps: with ps; [
      #   pynvim
      # ];
    };

    home.file = {
      ".config/nvim/lua" = {
        source = ./lua;
        recursive = true;
      };
      ".config/nvim/init.lua" = {
        source = ./init.lua;
      };
      ".config/nvim/lazy-lock.json" = {
        source = ./lazy-lock.json;
      };
    };

    home.packages = with pkgs; [
      # For :TSInstallFromGrammar
      tree-sitter
      # nodePackages.nodejs
      wakatime-cli
    ];

    configs.cli.aliases.extraAliases.vim = "nvim";

    home.activation = {
      nvimRemoveConfigCache = hmLib.hm.dag.entryAfter [ "writeBoundary" ] ''
        if [[ -v XDG_CACHE_HOME ]]; then
          CACHE="$XDG_CACHE_HOME"
        else
          CACHE="$HOME/.cache"
        fi
        NVIM_CACHE="$CACHE/nvim/luac"
        if [[ -d "$NVIM_CACHE" ]]; then
          run rm -r "$NVIM_CACHE"
        fi
      '';
    };
  };
}

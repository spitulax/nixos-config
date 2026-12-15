{ config
, pkgs
, lib
, myLib
, ...
}:
let
  inherit (myLib.hmHelper)
    packages
    ;

  inherit (lib)
    mkIf
    ;

  cfg = config.configs.dev;

  # ISSUE:
  # Are webdevs stupid?
  # pkgs.buildEnv error: two given paths contain a conflicting subpath:
  # `/nix/store/k3pcjz4kgiyn54m3jm2zb0rh4l0r7l9w-prettier-3.6.2/LICENSE' and
  # `/nix/store/zq21wnzgh6yf544m66qbh3r8qhwqgd8f-composer-2.8.11/LICENSE'
  composer = lib.hiPrio pkgs.phpPackages.composer;

  modules = with pkgs; {
    adb = {
      desc = "ADB";
      pkgs = [
        android-tools
        scrcpy
      ];
    };

    api = {
      desc = "API Testing";
      pkgs = [
        bruno
      ];
    };

    # Needs {NixOS Config}`configs.perf.enable`
    # TODO: Use `nixosConfig` input for assertion?
    benchmark = {
      desc = "Benchmarking";
      pkgs = [
        hyperfine
        cargo-flamegraph
        inferno
      ];
    };

    c3 = {
      desc = "C3";
      pkgs = [
        # TODO: Compile the newest c3c version
        # TODO: Build <https://github.com/lmichaudel/c3fmt>
        c3c
        (c3-lsp.overrideAttrs (_: _: {
          postInstall = ''
            mv $out/bin/lsp $out/bin/c3lsp
          '';
        }))
        gcc # Needs C runtime
      ];
    };

    cpp = {
      desc = "C/C++";
      pkgs = [
        (lib.hiPrio gcc)
        clang
        clang-tools
        meson
        ninja
        pkg-config
      ];
    };

    debugger = {
      desc = "Debuggers";
      pkgs = [
        gdb
        lldb
        valgrind
      ];
    };

    devenv = {
      desc = "devenv";
      pkgs = [
        devenv
      ];
    };

    flutter = {
      desc = "Flutter";
      pkgs = [
        flutter
        android-studio
        openjdk
        mesa-demos
      ];
    };

    go = {
      desc = "Go";
      pkgs = [
        go
        gopls
        golangci-lint
      ];
    };

    go-config = {
      desc = "Go (configuration only)";
      default = true;
    };

    godot = {
      desc = "Godot Engine";
      pkgs = [
        godot_4
        gdtoolkit_4
      ];
    };

    lua = {
      desc = "Lua";
      pkgs = [
        luajitPackages.lua
        stylua
        lua-language-server
      ];
    };

    make = {
      desc = "Make";
      pkgs = [
        gnumake
      ];
    };

    man = {
      desc = "Manual pages";
      pkgs = [
        man-pages
        man-pages-posix
        linux-manual
      ];
    };

    nix = {
      desc = "Nix";
      pkgs = [
        nil
        statix
        nixpkgs-fmt
        nixfmt
        nurl
      ];
    };

    odin = {
      desc = "Odin";
      pkgs = with mypkgs; [
        odin-git
        (ols.override {
          odinRoot = "${odin-git}/share";
        })
        odin-doc
      ];
    };

    php = {
      desc = "PHP";
      pkgs = [
        php
        intelephense
        mago
        composer
        laravel
      ];
    };

    python = {
      desc = "Python";
      pkgs = [
        (python3.withPackages (ps: with ps; [
          python-lsp-server
          pylsp-mypy
          flake8
          black
        ]))
      ];
    };

    rust = {
      desc = "Rust";
      pkgs = [
        # Enable `rust-overlay` first (not recommended)
        # rust-analyzer
        # rust-bin.stable.latest.default
      ];
    };

    rust-config = {
      desc = "Rust (configuration only)";
      default = true;
    };

    text = {
      desc = "Text";
      pkgs = [
        # prettier
      ];
    };

    web = {
      desc = "Web stuff (HTML, CSS, Javascript/Typescript)";
      pkgs = [
        deno
        typescript-language-server
        vue-language-server
        vscode-langservers-extracted
      ];
    };

    web-config = {
      desc = "Web stuff (configuration only)";
      default = true;
    };

    misc = {
      desc = "Miscellaneous";
      pkgs = [
        tokei
      ];
    };
  };

  devScript = pkgs.writeShellScriptBin "dev" ''
    nix develop $@ --command tmuxs
  '';

  # Update nixpkgs input to the system flake nixpkgs version to minimize redownload.
  updateNixpkgs =
    let
      jq = lib.getExe pkgs.jq;
    in
    pkgs.writeShellScriptBin "upnixpkgs" ''
      tmp="$(mktemp)"
      ${jq} '.nodes.nixpkgs = $nixpkgs' --argjson nixpkgs "$(${jq} '.nodes."nixpkgs-unstable"' "$XDG_FLAKE_DIR/flake.lock")" flake.lock > "$tmp"
      mv "$tmp" flake.lock
    '';
in
{
  options.configs.dev = packages.mkOptions {
    desc = n: "development utility: ${n}";
    inherit modules;
  };

  config = lib.mkMerge [
    {
      home = {
        packages =
          packages.mkConfig { inherit modules cfg; }
          ++ [
            devScript
            updateNixpkgs
          ];
      };
    }

    (mkIf cfg.adb.enable {
      configs.cli.aliases.extraAliases = {
        scrcpy = "scrcpy --render-driver=opengl";
      };
    })

    (mkIf cfg.flutter.enable {
      configs.dev.adb.enable = lib.mkForce true;

      home.sessionVariables = rec {
        ANDROID_SDK_ROOT = "${config.xdg.dataHome}/android/sdk";
        ANDROID_HOME = ANDROID_SDK_ROOT;
      };
    })

    (mkIf cfg.go-config.enable {
      home.sessionVariables.GOPATH = "${config.xdg.dataHome}/go";
    })

    (mkIf cfg.rust-config.enable {
      home = rec {
        sessionVariables.CARGO_HOME = "${config.xdg.dataHome}/cargo";
        sessionPath = [ "${sessionVariables.CARGO_HOME}/bin" ];
        file."${sessionVariables.CARGO_HOME}/config.toml".text = ''
          [build]
          target-dir = "${sessionVariables.CARGO_HOME}/target"

          [profile.benchmark]
          inherits = "release"
          debug = "line-tables-only"
        '';
      };
    })

    (mkIf cfg.web.enable {
      programs.neovim.extraWrapperArgs = [
        "--set"
        "VUE_LS_PATH"
        "${pkgs.vue-language-server}"
      ];
    })

    (mkIf cfg.web-config.enable {
      home = rec {
        sessionVariables.DENO_INSTALL_ROOT = "${config.xdg.dataHome}/deno";
        sessionPath = [ "${sessionVariables.DENO_INSTALL_ROOT}/bin" ];
      };
    })
  ];
}

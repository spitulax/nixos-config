{ config
, lib
, ...
}:
let
  cfg = config.configs.apps.browser;

  chromiumConfig = {
    enable = true;
    commandLineArgs =
      [
        "--password-store=kwallet6"
        "--profile-directory=Default"
        # "--gtk-version=4"
        # "--force-device-scale-factor=1.0" # without this sometimes tab bar gets unusually big at least on KDE Plasma Wayland
        "--enable-features=AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoDecodeLinuxGL"
        "--ignore-gpu-blocklist"
      ];
    extensions = [
      { id = "ammjkodgmmoknidbanneddgankgfejfh"; } # 7TV
      { id = "eimadpbcbfnmbkopoojfekhnkhdbieeh"; } # Dark Reader
      { id = "gebbhagfogifgggkldgodflihgfeippi"; } # Return YouTube Dislike
      { id = "mnjggcdmjocbbbhaepdhchncahnbgone"; } # SponsorBlock for YouTube
      { id = "nngceckbapebfimnlniiiahkandclblb"; } # Bitwarden Password Manager
      { id = "enamippconapkdmgfgjchkhakpfinmaj"; } # DeArrow
      { id = "khncfooichmfjbepaaaebmommgaepoid"; } # Unhook
    ];
  };
in
{
  options.configs.apps.browser = {
    brave = lib.mkEnableOption "Brave Browser";
    vivaldi = lib.mkEnableOption "Vivaldi Browser";
    chromeExecutable = lib.mkOption {
      type = lib.types.str;
      description = "Default Chromium browser executable name";
      default = null;
    };
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.brave {
      programs.brave = chromiumConfig;
    })

    (lib.mkIf cfg.vivaldi {
      programs.vivaldi = chromiumConfig;
    })

    {
      home.sessionVariables.CHROME_EXECUTABLE = cfg.chromeExecutable;
      configs.env.defaultPrograms.browser = cfg.chromeExecutable;
    }
  ];
}

{ ... }: {
  configs.desktop = {
    enable = true;
    wmEnvironment.gtkConfig = false;
    sway = {
      enable = true;
      monitor = {
        "eDP-1" = {
          mode = "1920x1080@60Hz";
          pos = "0 0";
          scale = "1";
          allow_tearing = "yes";
        };
      };
    };
  };
}

{ lib
, config
, ...
}:
let
  cfg = config.configs.desktop.wmEnvironment;

  # The same color from the sway config.
  colors = {
    # TODO: global theming
    base = "#191724";
    surface = "#1f1d2e";
    overlay = "#26233a";
    muted = "#6e6a86";
    subtle = "#908caa";
    text = "#e0def4";
    love = "#eb6f92";
    gold = "#f6c177";
    rose = "#ebbcba";
    pine = "#31748f";
    foam = "#9ccfd8";
    iris = "#c4a7e7";
    highlightLow = "#21202e";
    highlightMed = "#403d52";
    highlightHigh = "#524f67";
  };
in
{
  config = lib.mkIf cfg.enable {
    programs.tofi.enable = true;

    xdg.configFile = {
      "tofi/common".text = ''
        font = "monospace"
        font-size = 12

        text-color = ${colors.text}

        prompt-color = ${colors.base}
        prompt-background = ${colors.love}
        prompt-background-padding = 0, 8
        prompt-background-corner-radius = 0

        placeholder-color = ${colors.text}a8
        placeholder-background = ${colors.base}
        placeholder-background-padding = 0
        placeholder-background-corner-radius = 0

        input-background = ${colors.base}
        input-background-padding = 0
        input-background-corner-radius = 0

        default-result-background = ${colors.base}
        default-result-background-padding = 0
        default-result-background-corner-radius = 0

        alternate-result-color = ${colors.subtle}
        alternate-result-background = ${colors.base}
        alternate-result-background-padding = 0
        alternate-result-background-corner-radius = 0

        selection-color = ${colors.base}
        selection-background = ${colors.love}
        selection-background-padding = 0, 4
        selection-background-corner-radius = 0
        selection-match-color = ${colors.base}

        text-cursor = true
        text-cursor-style = block

        prompt-text = "RUN"
        prompt-padding = 16
        result-spacing = 20
        horizontal = true
        min-input-width = 128

        width = 100%
        height = 24
        background-color = ${colors.base}
        outline-width = 0
        border-width = 0
        padding-top = 0
        padding-bottom = 0
        padding-left = 0
        padding-right = 0

        anchor = bottom
      '';

      "tofi/config".text = ''
        include = "./common"
      '';

      "tofi/vertical".text = ''
        include = "./common"

        anchor = bottom
        result-spacing = 4
        width = 100%
        height = 256
        horizontal = false
      '';
    };
  };
}

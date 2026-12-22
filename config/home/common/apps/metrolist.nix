{ config
, lib
, pkgs
, ...
}:
let
  cfg = config.configs.apps.metrolist;
in
{
  options.configs.apps.metrolist.enable = lib.mkEnableOption "Metrolist music player";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      mypkgs.metrolist
    ];
  };
}

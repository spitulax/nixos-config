# Replace `foobar` with the option name with the correct hierarchy.
{ config
, lib
, ...
}:
let
  cfg = config.configs.foobar;
in
{
  options.configs.foobar.enable = lib.mkEnableOption "foobar";

  config = lib.mkIf cfg.enable {
    # ...
  };
}

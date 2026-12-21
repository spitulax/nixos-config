{ pkgs
, ...
}:
let
  cacheTime = 1 * 7 * 24 * 60 * 60;
in
{
  security = {
    polkit.enable = true;
  };
  environment.systemPackages = with pkgs; [
    libsecret
  ];
  programs.gnupg.agent = {
    enable = true;
    enableExtraSocket = true;
    settings = {
      default-cache-ttl = cacheTime;
      default-cache-ttl-ssh = cacheTime;
      max-cache-ttl = cacheTime;
      max-cache-ttl-ssh = cacheTime;
    };
  };
}

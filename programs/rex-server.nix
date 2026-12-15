{ osConfig, ... }:

{
  services.rex = {
    enable = true;
    tailscale = {
      enable = true;
      hostname = "${osConfig.networking.hostName}-rex";
    };
  };
}

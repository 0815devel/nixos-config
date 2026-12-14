{ config, ... }:

{
  services.ntopng = {
    enable = true;
    httpPort = 3000;
    interfaces = [ "any" ];
  };
}

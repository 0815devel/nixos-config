{ ... }:

{
  fileSystems."/var/lib/caddy" = {
    device = "10.10.40.1:/tank/services/reverse_proxy/data";
    fsType = "nfs";
  };

  networking = {
    hostName = "reverse_proxy";
    useDHCP = false;
  };

  systemd.network = {
    enable = true;
    wait-online.enable = true;
    networks."dmz" = {
      matchConfig.MACAddress = "02:00:00:00:00:07";
      networkConfig = {
        Address = [ "10.10.50.10/24" ];
        Gateway = "10.10.50.1";
        DNS = [ "1.1.1.1" ];
        DHCP = "no";
      };
    };
    networks."svc" = {
      matchConfig.MACAddress = "02:00:00:00:00:08";
      networkConfig = {
        Address = [ "10.10.60.10/24" ];
        DHCP = "no";
      };
    };
    networks."nfs" = {
      matchConfig.MACAddress = "02:00:00:00:00:03";
      networkConfig = {
        Address = [ "10.10.40.10/24" ];
        DHCP = "no";
      };
    };
  };

  services.caddy = {
    enable = true;
    openFirewall = true;
    httpPort = 80;
    httpsPort = 443;
    virtualHosts = {

      "navidrome.lboos.xyz".extraConfig = ''
        reverse_proxy http://10.10.60.11:4533 {
          header_up X-Real-IP {remote_host}
          header_up X-Forwarded-For {remote_host}
          header_up X-Forwarded-Proto {scheme}
        }
      '';

      "immich.lboos.xyz".extraConfig = ''
        reverse_proxy http://10.10.60.12:2283 {
          header_up X-Real-IP {remote_host}
          header_up X-Forwarded-For {remote_host}
          header_up X-Forwarded-Proto {scheme}

        }
      '';

      "jellyfin.lboos.xyz".extraConfig = ''
        @allowed remote_ip 10.10.10.0/24 10.10.30.0/24

        handle @allowed {
          reverse_proxy http://10.10.60.13:8096 {
            header_up X-Real-IP {remote_host}
            header_up X-Forwarded-For {remote_host}
            header_up X-Forwarded-Proto {scheme}
          }
        }

        handle {
          abort
        }
      '';
    };
  };

  system.stateVersion = "25.05";
}

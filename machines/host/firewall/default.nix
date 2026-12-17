{ ... }:

{
  imports = [
    ./input.nix
    ./output.nix
    ./forward.nix
    ./nat-destination.nix
    ./nat-soruce.nix
    ./bridge.nix
  ];

  networking = {
    nftables.enable = true;
    firewall.enable = false;
  };

  _module.args.nftIfaces = {
    EDGE = "br-edge";

    LAN = "br-lan";
    GUEST = "br-guest";
    IOT = "br-iot";
    DMZ = "br-dmz";
    SERVICE = "br-services";

    HOME = "wg-home";
    NETHERLANDS = "wg-nld";

    REVERSEPROXY = "vm-nfs-rp";
    JELLYFIN = "vm-nfs-jellyfin";
    NAVIDROME = "vm-nfs-music";
    IMMICH = "vm-nfs-immich";
  };
}

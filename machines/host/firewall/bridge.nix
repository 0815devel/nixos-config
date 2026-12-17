{ nftIfaces, ... }:

{
  networking.nftables.tables."vm-marks" = {
    family = "bridge";

    content = ''
      chain prerouting {
        type filter hook prerouting priority -300;

        iifname "${nftIfaces.REVERSEPROXY}" meta mark set 0x110;
        iifname "${nftIfaces.NAVIDROME}"    meta mark set 0x111;
        iifname "${nftIfaces.IMMICH}"       meta mark set 0x112;
        iifname "${nftIfaces.JELLYFIN}"     meta mark set 0x113;
      }
    '';
  };
}
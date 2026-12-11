{ nftIfaces, ... }:

{
  networking.nftables.tables."snat" = {
    family = "ip";

    content = ''
      chain postrouting {
        type nat hook postrouting priority 100;

        iifname "${nftIfaces.LAN}"     ip saddr 10.10.10.0/24 oifname "${nftIfaces.EDGE}"       masquerade;
        iifname "${nftIfaces.GUEST}"   ip saddr 10.10.20.0/24 oifname "${nftIfaces.EDGE}"       masquerade;
        iifname "${nftIfaces.IOT}"     ip saddr 10.10.30.0/24 oifname "${nftIfaces.NETHERLANDS}" masquerade;
        iifname "${nftIfaces.DMZ}"     ip saddr 10.10.50.0/24 oifname "${nftIfaces.EDGE}"       masquerade;
        iifname "${nftIfaces.SERVICE}" ip saddr 10.10.60.0/24 oifname "${nftIfaces.EDGE}"       masquerade;
        iifname "${nftIfaces.HOME}"    ip saddr 10.10.70.0/24 oifname "${nftIfaces.EDGE}"       masquerade;
      }
    '';
  };
}
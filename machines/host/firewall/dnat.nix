{ nftIfaces, ... }:

{
  networking.nftables.tables."dnat" = {
    family = "ip";

    content = ''
      chain prerouting {
        type nat hook prerouting priority 0;

        iifname "${nftIfaces.EDGE}" tcp dport 80  dnat to 10.10.50.10:80;
        iifname "${nftIfaces.EDGE}" tcp dport 443 dnat to 10.10.50.10:443;

        iifname "${nftIfaces.LAN}" udp dport 53 ip daddr != 10.10.10.1 dnat to 10.10.10.1;
        iifname "${nftIfaces.LAN}" tcp dport 53 ip daddr != 10.10.10.1 dnat to 10.10.10.1;

        iifname "${nftIfaces.GUEST}" udp dport 53 ip daddr != 10.10.20.1 dnat to 10.10.20.1;
        iifname "${nftIfaces.GUEST}" tcp dport 53 ip daddr != 10.10.20.1 dnat to 10.10.20.1;

        iifname "${nftIfaces.IOT}" udp dport 53 dnat to 1.1.1.1;
        iifname "${nftIfaces.IOT}" tcp dport 53 dnat to 1.1.1.1;
      }
    '';
  };
}
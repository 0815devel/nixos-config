{ nftIfaces, ... }:

{
  networking.nftables.tables."input" = {
    family = "ip";

    content = ''
      chain input {
        type filter hook input priority 0;
        policy drop;

        iifname lo accept;

        ct state established,related accept;

        icmp type echo-request accept;
        icmp type {
          destination-unreachable,
          time-exceeded,
          parameter-problem
        } accept;

        iifname "${nftIfaces.LAN}" \
          ip saddr 10.10.10.0/24 \
          accept;

        iifname "${nftIfaces.HOME}" \
          ip saddr 10.10.70.0/24 \
          accept;

        meta mark 0x110 \
          ip saddr 10.10.40.10 \
          ip daddr 10.10.40.1 \
          tcp dport 2049 \
          accept;

        meta mark 0x111 \
          ip saddr 10.10.40.11 \
          ip daddr 10.10.40.1 \
          tcp dport 2049 \
          accept;

        meta mark 0x112 \
          ip saddr 10.10.40.12 \
          ip daddr 10.10.40.1 \
          tcp dport 2049 \
          accept;

        meta mark 0x113 \
          ip saddr 10.10.40.13 \
          ip daddr 10.10.40.1 \
          tcp dport 2049 \
          accept;

        udp dport 51820 accept;

        udp dport 5353 accept;

        iifname != "${nftIfaces.EDGE}" udp dport 53 accept;
        iifname != "${nftIfaces.EDGE}" tcp dport 53 accept;
        iifname != "${nftIfaces.EDGE}" udp dport 67 accept;
        iifname != "${nftIfaces.EDGE}" udp dport 68 accept;
      }
    '';
  };
}
{ nftIfaces, ... }:

{
  networking.nftables.tables."forward" = {
    family = "ip";

    content = ''
      chain forward {
        type filter hook forward priority 0;
        policy drop;

        ct state established,related accept;

        iifname "${nftIfaces.LAN}" \
          ip saddr 10.10.10.0/24 \
          accept;

        iifname "${nftIfaces.GUEST}" \
          ip saddr 10.10.20.0/24 \
          oifname { "${nftIfaces.EDGE}", "${nftIfaces.DMZ}" } \
          accept;

        iifname "${nftIfaces.IOT}" \
          ip saddr 10.10.30.0/24 \
          oifname { "${nftIfaces.NETHERLANDS}", "${nftIfaces.DMZ}", "${nftIfaces.IOT}" } \
          accept;

        iifname "${nftIfaces.HOME}" \
          ip saddr 10.10.70.0/24 \
          accept;

        iifname "${nftIfaces.SERVICE}" \
          ip saddr 10.10.40.0/24 \
          oifname "${nftIfaces.EDGE}" \
          accept;

        iifname "${nftIfaces.EDGE}" \
          oifname "${nftIfaces.DMZ}" \
          ip daddr 10.10.50.10 \
          tcp dport { 80, 443 } \
          accept;

        iifname "${nftIfaces.DMZ}" \
          ip saddr 10.10.50.10 \
          oifname "${nftIfaces.SERVICE}" \
          ip daddr 10.10.60.11 \
          tcp dport 4533 \
          accept;

        iifname "${nftIfaces.DMZ}" \
          ip saddr 10.10.50.10 \
          oifname "${nftIfaces.SERVICE}" \
          ip daddr 10.10.60.12 \
          tcp dport 2283 \
          accept;

        iifname "${nftIfaces.DMZ}" \
          ip saddr 10.10.50.10 \
          oifname "${nftIfaces.SERVICE}" \
          ip daddr 10.10.60.13 \
          tcp dport 8096 \
          accept;

        iifname "${nftIfaces.DMZ}" \
          ip saddr 10.10.50.10 \
          oifname "${nftIfaces.EDGE}" \
          accept;
      }
    '';
  };
}
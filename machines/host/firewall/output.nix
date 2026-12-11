{ nftIfaces, ... }:

{
  networking.nftables.tables."output" = {
    family = "ip";

    content = ''
      chain output {
        type filter hook output priority 0;
        policy accept;
      }
    '';
  };
}
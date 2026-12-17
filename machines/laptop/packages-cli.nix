{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    htop
    git
    pciutils
    lshw
    ethtool
    wireguard-tools
    tcpdump
    distrobox 
    nixd
    nil
  ];
}

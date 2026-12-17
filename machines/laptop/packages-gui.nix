{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    firefox
    vscode
    zed-editor
    vlc
    picard
    easytag
    asunder
    gnumeric
    remmina
    virt-viewer
    virt-manager
  ];
}

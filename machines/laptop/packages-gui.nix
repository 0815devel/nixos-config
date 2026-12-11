{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    firefox
    vscode
    zed-editor
    vlc
    gnumeric
    remmina
    virt-viewer
    virt-manager
  ];
}

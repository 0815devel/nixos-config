{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./hardware-settings.nix
    ./users.nix
    ./graphics.nix
    ./audio.nix
    ./frameworks.nix
    ./packages-cli.nix
    ./packages-gui.nix
    ./desktop.nix
    ./powersave.nix
    ./libvirt.nix
    ./vmware.nix
    ../../profiles/base
    ../../profiles/nix
  ];

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    registry.nixpkgs.flake = inputs.nixpkgs;
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
  };

  system.configurationRevision = inputs.self.rev or "dirty";

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}

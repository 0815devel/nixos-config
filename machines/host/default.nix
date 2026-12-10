{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./zfs.nix
    ./users.nix
    ./packages.nix
    ./services
    ./firewall
    ./network
    ../../profiles/base
    ../../profiles/nix
    ../../microvm
  ];

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  powerManagement = {
    enable = true;
    cpuFreqGovernor = "ondemand";
  };

  boot.kernelParams = [
    "pcie_aspm=powersave" # Enable ASPM in power-saving mode
    "intel_pstate=enable" # Enable dynamic CPU frequency scaling
  ];

  hardware.cpu.intel.updateMicrocode = true;

  system.autoUpgrade = {
    enable = true;
    dates = "Tue,Fri 03:00";
    allowReboot = false;
    operation = "switch";
    flake = "/etc/nixos#host";
    flags = [
      "--recreate-lock-file"
      "--no-write-lock-file"
      "--refresh"
      "--print-build-logs"
    ];
  };

  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    settings.auto-optimise-store = true;
    registry.nixpkgs.flake = inputs.nixpkgs;
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
  };

  programs.nix-ld.enable = true;

  system.configurationRevision = inputs.self.rev or "dirty";

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}

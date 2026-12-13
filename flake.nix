{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    microvm = {
      url = "github:microvm-nix/microvm.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    {
      self,
      nixpkgs,
      microvm,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      rev = self.rev or null;
      dirtyRev = self.dirtyRev or null;
    in
    {
      nixosConfigurations."host" = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit self inputs microvm; };
        debugRevision = { inherit rev dirtyRev; };
        modules = [ ./machines/host ];
      };
    };
}

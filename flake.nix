# Plumbing: you should never need to edit this file.
# Everything you configure lives in machine.nix.
{
  description = "MWR NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }: {
    # Build with: sudo nixos-rebuild switch --flake .#mwr
    nixosConfigurations.mwr = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        home-manager.nixosModules.home-manager
        ./modules
        ./machine.nix
      ];
    };
  };
}

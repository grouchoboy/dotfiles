{
  description = "Multi-machine NixOS flake configuration";

  inputs = {
    # nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    pi = {
      url = "github:earendil-works/pi/stable";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.nixpkgs-darwin-x64.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, antigravity-nix, pi, ... }@inputs:
    let
      inherit (nixpkgs) lib;

      # Helper function to generate host configurations
      mkHost = { hostname, system ? "x86_64-linux", extraModules ? [] }:
        lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs self; };
          modules = [
            ./hosts/common
            ./hosts/${hostname}
          ] ++ extraModules;
        };
    in
    {
      nixosConfigurations = {
        vm = mkHost {
          hostname = "vm";
        };

        example = mkHost {
          hostname = "example";
        };

        guest = mkHost {
          hostname = "guest";
        };
      };
    };
}

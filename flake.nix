{
  description = "Library of Prospero";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nixos-hardware-fw = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixos-hardware-fw,
      zen-browser,
      ...
    }:
    let
      system = "x86_64-linux";
    in
    {
      nixosConfigurations = {
        prospero = nixpkgs.lib.nixosSystem {
          inherit system;

          specialArgs = {
            inherit zen-browser;
            primaryUser = "lwi";
          };
          modules = [
            ./hosts/prospero
            nixos-hardware-fw.nixosModules.framework-amd-ai-300-series
          ];
        };
      };
    };
}

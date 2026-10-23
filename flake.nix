{
  description = "Library of Prospero";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nixos-hardware-fw.url = "github:NixOS/nixos-hardware/master";

    zen-browser = {
      url = "github:youwen5/zen-browser-flake/6979f283e596eead5459a6f181dbb735a10c8588";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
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
            ./hardware/prospero-hardware.nix
            ./hardware/laptop-lid.nix
            ./configuration.nix
            ./networking/netbird.nix
            ./networking/tailscale.nix
            ./networking/homelab-config.nix
            ./users/lwi.nix
            ./virtualisation/docker.nix
            nixos-hardware-fw.nixosModules.framework-amd-ai-300-series
          ];
        };
      };
    };
}

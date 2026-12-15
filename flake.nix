{
  description = "A very 'basic' flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    nixpkgs-stable.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
    preservation.url = "github:nix-community/preservation";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    hidden = {
      url = "path:/persist/etc/nixos/hidden.nix";
      flake = false;
    };
  };

  outputs = inputs: {
    overlays = import ./overlays { inherit inputs; };

    nixosConfigurations = {
      fw13 = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          inputs.disko.nixosModules.disko
          inputs.preservation.nixosModules.default
          inputs.nixos-hardware.nixosModules.framework-intel-core-ultra-series3
          ./modules
          ./hosts/fw13
          "${inputs.hidden}"
        ];
      };
    };
  };
}

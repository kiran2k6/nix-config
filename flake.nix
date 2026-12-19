{
  description = "Kiran's NixOS configuration";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hjem-impure = {
      url = "github:Rexcrazy804/hjem-impure";
      inputs.nixpkgs.follows = "";
      inputs.hjem.follows = "";
    };
    basix = {
      url = "github:NotAShelf/Basix";
      inputs.nixpkgs.follows = "nixpkgs"; # is this required? idk
    };
  };
  outputs =
    inputs@{ nixpkgs, hjem, ... }:
    {
      nixosConfigurations = {
        x515 = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            hjem.nixosModules.default

            ./dotfiles
            ./modules
            ./system/x515
            ./users/kiran
          ];
        };
      };
    };
}

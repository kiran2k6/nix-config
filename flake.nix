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
    inputs@{
      nixpkgs,
      hjem,
      basix,
      ...
    }:
    {
      nixosConfigurations = {
        x515 =
          let
            scheme = "catppuccin-mocha";
            baseTheme = basix.schemeData.base24.${scheme};
            primary = baseTheme.palette.base0E;
            secondary = baseTheme.palette.base0D;
            palette = baseTheme.palette // {
              primary = primary;
              secondary = secondary;
            };
            theme = baseTheme // {
              palette = palette;
            };
          in
          nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs;
              inherit theme;
            };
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
